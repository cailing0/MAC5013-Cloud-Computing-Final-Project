#!/usr/bin/env bash
# Run with bash on Inventory-LoadGenerator after checking total spend.
set -euo pipefail
cd "$HOME/partb-results"
[[ $(hostname -s) == REDACTED-LOADGEN ]] || { echo "Check LoadGenerator hostname"; exit 1; }
printf 'selection=Q2' | cmp - q2-post.txt || { echo "Check POST data"; exit 1; }
url=http://REDACTED-ALB.example.invalid/query2.php
command -v ab
curl -fsS --max-time 15 --data-binary @q2-post.txt -D - -o /dev/null "$url" | grep -i '^X-Cache:'
echo "600 seconds, 40 concurrent requests. May trigger paid scale-out."
read -r -p "After verifying budget and lab authorisation, type RUN to start: " reply
[[ $reply == RUN ]] || exit 1
id=$(date -u +%Y%m%dT%H%M%SZ)
log=optimised-t600-c40-$id.txt
{
hostname
date -u '+Start %FT%TZ'
rc=0
ab -t 600 -n 3000000 -c 40 -p q2-post.txt -T application/x-www-form-urlencoded "$url" || rc=$?
date -u '+End %FT%TZ'
echo "ApacheBench exit $rc"
} 2>&1 | tee "$log"
tar -czf "$HOME/PartB-$id.tar.gz" -C "$HOME" partb-results
echo "Archive: $HOME/PartB-$id.tar.gz"
awk '/Time taken for tests:/{d=$5} /Complete requests:/{n=$3} /Failed requests:/{f=$3} /Non-2xx responses:/{e=$3} $1=="95%"{p=$2} END{if(d<600 || !n || !p || !/exit 0$/){print "Incomplete or invalid run. Review raw log.";exit 1} printf "p95 %d ms, failed %d, non-2xx %d, complete %d\n",p,f,e,n; print "Check both error counts for overlap. Do not add them blindly."}' "$log"
