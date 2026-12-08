import Day05.Solution
import Day05.Input

namespace Day05

def print_solution : IO Unit := do
  -- let input ← read (System.FilePath.mk "Day05/input.txt")
  let input ← read (System.FilePath.mk "Day05/example.txt")
  let bs := input.get!.toList
  let s := Std.HashSet.emptyWithCapacity.insert 0
  IO.println bs
  IO.println "Part a)"
  IO.println ((after_n_steps s bs 3).fold (· + ·) 0)
  IO.println "Part b)"
  IO.println ((after_n_steps_striped s bs 10000).fold (· + ·) 0)

end Day05
