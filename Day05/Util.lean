namespace Day05

inductive Button where
  | digit : Nat → Button
  | mul : Nat → Button
  | div : Nat → Button
  | repl : Nat → Nat → Button
  | oct : Button
  | bksp : Button

instance : ToString Button where
  toString b := match b with
  | .digit n => s!"[{n}]"
  | .mul n => s!"[*{n}]"
  | .div n => s!"[/{n}]"
  | .repl n m => s!"[{n}→{m}]"
  | .oct => s!"[oct]"
  | .bksp => s!"[bksp]"


def to_oct_digits : Nat → Array Nat
  | 0 => #[]
  | n + 1 =>
    ( to_oct_digits ((n + 1) / 8) ) ++ [(n + 1) % 8]

def to_dec_digits : Nat → Array Nat
  | 0 => #[]
  | n + 1 =>
    ( to_dec_digits ((n + 1) / 10) ) ++ [(n + 1) % 10]

def from_dec_digits : Array Nat → Nat :=
  Array.foldl (fun c d ↦ c * 10 + d ) 0


def Button.apply (b : Button) (v : Nat) : Nat := match b with
  | .digit n => v*10 + n
  | .mul n => v*n
  | .div n => v / n
  | .repl n m => if n == 0 && v == 0 then m
      else from_dec_digits ((to_dec_digits v).map (fun x ↦ if x == n then m else x))
  | .oct => from_dec_digits (to_oct_digits v)
  | .bksp => from_dec_digits (dgs.take (dgs.size-1)) where dgs := to_dec_digits v


end Day05
