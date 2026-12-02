import Lake

open System Lake DSL

package aoc2026 where version := v!"0.1.0"

lean_lib Day01

lean_lib Day02

@[default_target] lean_exe aoc2026 where root := `Main
