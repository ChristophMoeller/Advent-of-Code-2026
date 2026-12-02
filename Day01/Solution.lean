import Std

namespace Day01

def count [BEq α] [Hashable α] : List α → Std.HashMap α Nat :=
    List.foldl rd (Std.HashMap.emptyWithCapacity) where
    rd := fun cs v ↦ (cs.insertIfNew v 1).modify v (· + 1)

def sort_by_count [Ord α] [BEq α] [Hashable α] : List α → Array α :=
    (Array.map Prod.fst) ∘ (Array.qsort · ( ·.snd < ·.snd )) ∘ Std.HashMap.toArray ∘ count

def product_of_first_three [Mul α] (entries : Array α) : Option α := do
    let a ← entries[0]?
    let b ← entries[1]?
    let c ← entries[2]?
    pure (a * b * c)


def solve (rev : Bool) : List Int → Option Int :=
    product_of_first_three ∘ (if rev then Array.reverse else id) ∘ sort_by_count

end Day01
