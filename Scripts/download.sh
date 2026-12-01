#!/bin/bash
set -euo pipefail

swift build --product aoc-cli
aoc_cli="$(swift build --show-bin-path)/aoc-cli"

for year in 2024 2025 2026; do
    day=$(ls -1v "Sources/AdventOfCode$year" | grep -E 'Day[0-9]+.swift' | sort -V | tail -1 | grep -oE '[0-9]+')
    for ((i=1; i<=day; i++)); do
        [ -f "Sources/AdventOfCode$year/Inputs/day$i.txt" ] || echo "$year $i"
    done
done | xargs -r -P 4 -n 2 sh -c 'echo "Fetching $1 day $2 input..." && "$0" fetch -d "$2" -y "$1"' "$aoc_cli"
