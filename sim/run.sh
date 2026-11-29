#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

args=()
case "${1:-iverilog}" in
  iverilog)
    ;;
  iverilog-waves)
    args=(+waves)
    ;;
  *)
    echo "Uso: bash sim/run.sh [iverilog|iverilog-waves]" >&2
    exit 2
    ;;
esac

mkdir -p build
cd build
iverilog -g2012 -s tb -o vigia_tb ../rtl/vigia.sv ../sim/tb.sv
vvp vigia_tb "${args[@]}"
if [[ "${#args[@]}" -ne 0 ]]; then
    printf 'Forma de onda VCD: %s/t3-guard.vcd\n' "$PWD"
fi
