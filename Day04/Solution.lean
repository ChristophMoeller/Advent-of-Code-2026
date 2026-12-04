import Std
import Day04.Util

namespace Day04


def build_instructions
    (code : List (Option Color))
    (idx : Nat)
    (instr : Array (Option Color))
    : Option (Array (Option Color))
    := match code with
        | x :: xs => (build_instruction x instr) >>= build_instructions xs (idx + 1)
        | [] => some instr
    where
        build_instruction x instr := instr.modifyM (idx % instr.size) (mod x)
        mod x i := match (x, i) with
            | (none, j) => some j
            | (some y, none) => some (some y)
            | (some y, some z) => if y == z then some (some y) else none

def find_instructions (code : List (Option Color)) : Array (Option Color) :=
    ((1...=code.length).iter.findSome? instr_of_size).getD code.toArray
    where
        instr_of_size n := build_instructions code 0 (Array.replicate n none)

end Day04
