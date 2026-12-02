import Day02.Util

namespace Day02

def distance (x : Color) (y : Color) : Nat :=
  if d ≤ 0 then Int.toNat (d + 6) else Int.toNat d where d := y.value - x.value

def total_distance (ls : List Color) : Nat :=
  match ls with
  | x :: y :: xs => (distance x y) + total_distance (y :: xs)
  | _ => 0

def solve_distance : List Color → Nat :=
  total_distance ∘ ( Color.red :: · )

def solve_distance_rearranged : List Color → Nat :=
  solve_distance ∘ Array.toList ∘ Array.reverse ∘ Array.qsortOrd ∘ List.toArray

end Day02
