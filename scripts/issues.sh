#!/usr/bin/env bash

milestones=(
  "1|Radio baseline"
  "2|Build toolchain"
  "3|AXI4-Lite hello world"
  "4|AXI-Stream pass-through"
  "5|Power detector in the FPGA"
  "6|Sweep control on the ARM"
  "7|Python visualization and detection"
  "8|Verification with loopback"
  "9|Real-world measurements and docs"
  "10|FFT in the FPGA (stretch)"
)

for entry in "${milestones[@]}"; do
  n="${entry%%|*}"
  name="${entry#*|}"
  ms="M$n - $name"
  gh api "repos/{owner}/{repo}/milestones" -f title="$ms" > /dev/null
  gh issue create --title "M$n: $name" \
                  --body-file "docs/issues/m$n.md" \
                  --label milestone \
                  --milestone "$ms"
done