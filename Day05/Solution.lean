import Std
import Day05.Util

namespace Day05

def apply_to_all (set : Std.HashSet Nat) (bs : List Button) : Std.HashSet Nat :=
  set.fold (fun s v ↦ s.insertMany (bs.map (fun b ↦ b.apply v)) ) set

def after_n_steps (set : Std.HashSet Nat) (bs : List Button) : Nat → Std.HashSet Nat
  | 0 => set
  | n + 1 => after_n_steps (apply_to_all set bs) bs n

def strip : Std.HashSet Nat → Std.HashSet Nat := Std.HashSet.filter (· < 10000)

def after_n_steps_striped (set : Std.HashSet Nat) (bs : List Button) : Nat → Std.HashSet Nat
  | 0 => set
  | n + 1 => after_n_steps_striped (strip (apply_to_all set bs)) bs n

end Day05
