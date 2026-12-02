namespace Day01

def read (path : System.FilePath) : IO (List Int) := do
  let input ← IO.FS.readFile path
  let lines := input.splitToList (· == '\n')
  pure (lines.filterMap String.toInt?)

end Day01
