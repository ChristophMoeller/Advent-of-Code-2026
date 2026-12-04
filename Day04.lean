import Day04.Solution
import Day04.Input

namespace Day04

def print_solution : IO Unit := do
  -- let ts ← read (System.FilePath.mk "Day04/input.txt")
  let ts ← read (System.FilePath.mk "Day04/example2.txt")
  IO.println "Part a)"
  IO.println (ts.map (Array.size ∘ find_instructions)).sum
  IO.println "Part b)"
  IO.println (find_instructions ts.flatten).size
end Day04
