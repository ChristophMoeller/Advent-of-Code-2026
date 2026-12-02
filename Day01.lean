import Day01.Solution
import Day01.Input

namespace Day01

def print_solution : IO Unit := do
  let input ← read (System.FilePath.mk "Day01/example.txt")
  -- let input ← read (System.FilePath.mk "Day01/input.txt")
  IO.println (solve true input)
  IO.println (solve false input)

end Day01
