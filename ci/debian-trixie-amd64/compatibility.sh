#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
printf 'Host internal\n HostName example.invalid\n User ci\n Port 2222\n' > "$work/config"
ssh -F "$work/config" -G -T internal > "$work/options"
grep -Fx 'hostname example.invalid' "$work/options"
grep -Fx 'user ci' "$work/options"
grep -Fx 'port 2222' "$work/options"
