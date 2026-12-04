import Day04.Util

namespace Day04

def read (path : System.FilePath) : IO (List (List (Option Color))) := do
  let input ← IO.FS.readFile path
  let lines := input.splitToList (· == '\n')
  let lines_ls := lines.map String.toList
  pure (lines_ls.map ( List.map (Color.fromChar) ))

end Day04
