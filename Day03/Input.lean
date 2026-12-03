import Std

namespace Day03


def parse (ts : Std.HashSet (Nat × Nat) ) (line : Nat) (column : Nat) : List Char → Std.HashSet (Nat × Nat)
  | [] => ts
  | x :: xs => match x with
    | '#' => parse (ts.insert (line, column)) line (column + 1) xs
    | '\n' => parse ts (line + 1) 0 xs
    | _ => parse ts line (column + 1) xs


def read (path : System.FilePath) : IO ( Std.HashSet (Nat × Nat) ) := do
  let input ← IO.FS.readFile path
  pure (parse (Std.HashSet.emptyWithCapacity) 0 0 input.toList)


end Day03
