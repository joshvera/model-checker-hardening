#!/usr/bin/env bash
# campaign.sh CORPUS MODE ENTRIES: init a FuzzTLA corpus with Spock (or the capture stand-in)
# as the generic checker against TLC, run it, and print the disagreements. Run `make package
# spock-build` first. MAX_CPUS caps the cores the run uses (default: all of them).
#
# Exits nonzero when the run fails, when Spock crashes other than by refusing a module
# (`Spock translation: unsupported`) or timing out, or when Spock disagrees with TLC on an
# entry that no finding or conformance note explains (gate.py: triager label NEW). Known
# disagreements pass. MIN_AGREE and MIN_VERDICTS (default 0) fail a run that compared fewer
# entries, or got fewer Spock verdicts, than that. SEED fixes the generator's seed.
set -euo pipefail
corpus=$1 mode=$2 entries=$3
here=$(cd "$(dirname "$0")" && pwd)
mch=$(cd "$here/../.." && pwd)
if [ "$mode" = capture ]; then toml=$here/capture.toml; export FUZZTLA_CAPTURE=$PWD/capture
else toml=$mch/generic/spock.toml; fi
"$mch/bin/fuzztla" init --how=pbt --corpus "$corpus" --generic "$toml"
python3 "$here/configure.py" "$corpus/config.toml" "$entries" "${MAX_CPUS:-}" "${SEED:-}"
"$mch/bin/fuzztla" run --corpus "$corpus" ${MAX_CPUS:+--max-cpus="$MAX_CPUS"} 2>&1 | tail -80 | tee "$corpus/summary.txt"
# The modules behind each disagreement, and in capture mode TLC's verdict of every entry.
dirs="03aggregator-fail 02gen-crash"
[ "$mode" = capture ] && dirs="02tlc-pass 02tlc-counterexample 02tlc-fail 02tlc-crash"
for d in $dirs; do
  mkdir -p "$corpus/differ/$d"
  for f in "$corpus/$d"/*.cbor; do
    [ -e "$f" ] || continue
    h=$(basename "$f" .cbor)
    "$mch/bin/fuzztla" print --corpus "$corpus" "$f" > "$corpus/differ/$d/$h.tla" || true
    [ "$mode" = capture ] && continue
    "$mch/bin/fuzztla" print --corpus "$corpus" --apalache-ir "$f" > "$corpus/differ/$d/$h.json" 2>/dev/null || true
    "$mch/bin/fuzztla" print --corpus "$corpus" --envelope "$f" > "$corpus/differ/$d/$h.envelope" 2>&1 || true
    # The known-defect shapes of the module, which shapes.py reads for printer defects.
    if [ "$d" = 03aggregator-fail ]; then
      "$mch/bin/fuzztla" print --corpus "$corpus" --known-defects "$mch/signatures/all-defects.toml" "$f" \
        > "$corpus/differ/$d/$h.known" 2>&1 || true
    fi
  done
done
status=0
if [ "$mode" != capture ]; then
  # Classify the disagreements against FuzzTLA's known findings (NEW = unexplained).
  python3 -m pip install -q -r "$mch/script/requirements.txt" >/dev/null 2>&1 || true
  python3 "$mch/script/triager.py" "$corpus" || true
  cp "$corpus"/*triage.csv "$corpus/differ/" 2>/dev/null || true
  # Printer defects leave no diagnostic to triage: name them by the module's shape.
  python3 "$here/shapes.py" "$corpus" || status=1
  cp "$corpus"/02gen-crash/*.stacktrace "$corpus/differ/02gen-crash/" 2>/dev/null || true
  python3 "$here/crashes.py" "$corpus/02gen-crash" || status=1
  python3 "$here/gate.py" "$corpus" --min-agree "${MIN_AGREE:-0}" --min-verdicts "${MIN_VERDICTS:-0}" || status=1
fi
# Artifacts don't reach every reader, so on CI the log carries them too, as a base64 tarball.
if [ -z "${CI:-}" ]; then
  :
elif [ "$mode" = capture ]; then
  echo "BEGIN-TARBALL"; tar czf - -C "$corpus" differ -C "$PWD" capture | base64 -w 0; echo; echo "END-TARBALL"
else
  echo "BEGIN-TARBALL"; tar czf - -C "$corpus" differ summary.txt | base64 -w 0; echo; echo "END-TARBALL"
fi
exit $status
