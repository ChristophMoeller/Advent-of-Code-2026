import Std

namespace Day03

abbrev Forest : Type := Std.HashSet (Nat × Nat)

def height (ts : Forest) : Nat :=
    ts.fold (fun m t ↦ t.fst.max m ) 0

def width (ts : Forest) : Nat :=
    ts.fold (fun m t ↦ t.snd.max m ) 0

def diameter (ts : Forest) : Nat :=
    min (height ts) (width ts)

def offset (x : Nat × Nat) (o : Int × Int) : Option (Nat × Nat) := do
    let a ← (x.fst + o.fst).toNat?
    let b ← (x.snd + o.snd).toNat?
    pure (a, b)

def contains_offset (ts : Forest) (x : Nat × Nat) (o : Int × Int) : Bool :=
    ((offset x o).map ts.contains).getD false

def has_square_with_corner (ts : Forest) (corner : Nat × Nat) (o : Int × Int) : Bool :=
    (contains_offset ts corner (0,0)) &&
    (contains_offset ts corner (o.fst,o.snd)) &&
    (contains_offset ts corner (-o.snd,o.fst)) &&
    (contains_offset ts corner (o.fst - o.snd, o.snd + o.fst))

def count_squares_with_corner (ts : Forest) (ss : List (Nat × Nat)) (corner : Nat × Nat) : Nat :=
    ss.iter.fold rd 0
    where
        rd c o := if (hs o) then c + 1 else c
        hs o := has_square_with_corner ts corner ( Int.ofNat o.fst, Int.ofNat o.snd )

def search_space (ts : Forest) : List (Nat × Nat) :=
    (1...=(diameter ts)).toList.map fun x ↦ (x,0)

def rotated_search_space (ts : Forest) : List (Nat × Nat) :=
    (1...=(diameter ts)).toList.flatMap fun i ↦
    (0...=(diameter ts)).toList.map fun j ↦ (i, j)


def count_squares (ss : List (Nat × Nat)) (ts : Forest) : Nat :=
    (ts.iter.map (count_squares_with_corner ts ss)).fold (· + ·) 0

end Day03
