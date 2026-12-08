import Lake

open System Lake DSL

package aoc2026 where version := v!"0.3.0"

lean_lib Day01

lean_lib Day02

lean_lib Day03

lean_lib Day04

lean_lib Day05

@[default_target] lean_exe aoc2026 where root := `Main
