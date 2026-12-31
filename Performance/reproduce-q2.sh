#!/usr/bin/env bash
# Reproduction helper reconstructed from the reported methodology.
# This is NOT a recovered copy of the original final test command.
# Run only in an authorised lab with sufficient budget.
set -euo pipefail
if [[ $# -ne 2 ]]; then
  echo "Usage: bash reproduce-q2.sh http://YOUR-ALB/query2.php baseline|optimised" >&2
  exit 2
fi
url=$1
phase=$2
[[ "$url" =~ ^https?://[^/]+/query2\.php$ ]] || { echo "Specify a valid lab ALB query2.php URL." >&2; exit 2; }
[[ "$phase" == baseline || "$phase" == optimised ]] || exit 2
command -v ab >/dev/null
printf 'This test issues requests for 600 seconds at concurrency 40 and may incur AWS charges.\n'
read -r -p "If authorised and budget-checked, type RUN: " answer
[[ "$answer" == RUN ]] || exit 1
stamp=$(date -u +%Y%m%dT%H%M%SZ)
dir="q2-${phase}-${stamp}"
mkdir "$dir"
printf 'selection=Q2' > "$dir/q2-post.txt"
hostname > "$dir/hostname.txt"
date -u +%FT%TZ > "$dir/start_utc.txt"
# A high request ceiling avoids premature termination before 600 seconds.
# Verify the actual test duration in the raw output.
set +e
ab -t 600 -n 10000000 -c 40 -p "$dir/q2-post.txt" -T application/x-www-form-urlencoded "$url" > "$dir/results.txt" 2>&1
rc=$?
set -e
date -u +%FT%TZ > "$dir/end_utc.txt"
printf '%s\n' "$rc" > "$dir/exit_code.txt"
cat "$dir/results.txt"
exit "$rc"
