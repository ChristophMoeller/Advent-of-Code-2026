import Day02.Util
import Day02.Solution
import Day02.Input

namespace Day02

def print_solution : IO Unit := do
  -- let input ← read (System.FilePath.mk "Day02/input.txt")
  let input ← read (System.FilePath.mk "Day02/examples.txt")
  IO.println "Part a)"
  IO.println (input.map solve_distance)
  IO.println "Part b)"
  IO.println (input.map solve_distance_rearranged)

end Day02
