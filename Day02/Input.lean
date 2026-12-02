import Day02.Util

namespace Day02

def read (path : System.FilePath) : IO (List (List Color)) := do
  let input ← IO.FS.readFile path
  let lines := input.splitToList (· == '\n')
  let lines_ls := lines.map String.toList
  pure (lines_ls.map ( List.filterMap Color.fromChar ))

end Day02
