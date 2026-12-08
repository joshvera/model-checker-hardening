#!/usr/bin/env bash
# run-local.sh [ENTRIES] [CORPUS]: a Spock-vs-TLC FuzzTLA campaign on this machine (Josh's
# Mac, or any box with JDK 25, Maven, Python 3 and Rust), for runs longer than Actions' 6 h.
#
# Builds FuzzTLA from this checkout and Spock at SPOCK_REV (make spock-build), then runs
# campaign.sh. The corpus defaults to ~/fuzztla-corpora/spock-<date>; disagreements land in
# CORPUS/differ. To grow a finished corpus: raise max_entries in CORPUS/config.toml and run
#   bin/fuzztla run --corpus CORPUS --continue
# (not this script, which inits a fresh corpus). A corpus keeps its own copy of the checker
# in CORPUS/tools, so a running campaign is not affected by changes here.
set -euo pipefail
entries=${1:-5000}
corpus=${2:-$HOME/fuzztla-corpora/spock-$(date +%Y%m%d-%H%M)}
mch=$(cd "$(dirname "$0")/../.." && pwd)
(cd "$mch" && mvn -B -q -DskipTests package && make -s spock-build)
mkdir -p "$(dirname "$corpus")"
status=0
"$mch/script/spock/campaign.sh" "$corpus" campaign "$entries" > "$corpus.log" 2>&1 || status=$?
sed -n '/^Random seed/,/^Cex:/p' "$corpus.log"
grep '^unexpected Spock crash' "$corpus.log" || true
echo "Corpus: $corpus (log $corpus.log); disagreements in $corpus/differ"
exit $status
