#!/bin/sh

day=$1
swift test --parallel --filter "AdventOfCode2026Tests.Day(${day})Tests"
