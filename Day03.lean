import Day03.Solution
import Day03.Input

namespace Day03

def print_solution : IO Unit := do
  let ts ← read (System.FilePath.mk "Day03/input.txt")
  -- let ts ← read (System.FilePath.mk "Day03/example5.txt")
  IO.println "Part a)"
  IO.println (count_squares (search_space ts) ts)
  IO.println "Part b)"
  IO.println (count_squares (rotated_search_space ts) ts)

end Day03
