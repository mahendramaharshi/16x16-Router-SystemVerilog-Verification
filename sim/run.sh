#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p results
vcs -full64 -sverilog -timescale=1ns/1ps -f sim/files.f -o simv
./simv +TC="${1:-0}" | tee results/regression.log
