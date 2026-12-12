#!/bin/bash
# Resumes the 500k campaign on 6 cores (code d95fa15; spock and the translator are the corpus's tools/ copies).
export JAVA_HOME=/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home
export PATH="$JAVA_HOME/bin:$PATH" RUSTUP_TOOLCHAIN=1.97
C=$HOME/fuzztla-corpora/spock-500k; M=$HOME/github/fuzztla-spock-fork
echo "$(date -u +%FT%TZ) starting fuzztla run --continue --max-cpus=6"
"$M/bin/fuzztla" run --corpus "$C" --continue --max-cpus=6 > "$C.run2.log" 2>&1
rc=$?
echo "$(date -u +%FT%TZ) campaign exit $rc"
tail -80 "$C.run2.log" > "$C/summary.txt"
