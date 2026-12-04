namespace Day04

-- Reused from Day 02

inductive Color where
  | red
  | orange
  | yellow
  | green
  | blue
  | violet

deriving instance BEq for Color

instance : ToString Color where
  toString c := match c with
    | .red => "r"
    | .orange => "o"
    | .yellow => "y"
    | .green => "g"
    | .blue => "b"
    | .violet => "v"

def Color.value (c : Color) : Int :=
  match c with
  | .red => 6
  | .orange => 1
  | .yellow => 2
  | .green => 3
  | .blue => 4
  | .violet => 5

def Color.fromChar (c : Char) : Option Color :=
  match c with
  | 'r' => some red
  | 'o' => some orange
  | 'y' => some yellow
  | 'g' => some green
  | 'b' => some blue
  | 'v' => some violet
  | _ => none

instance : Ord Color where
  compare x y := compare x.value y.value

end Day04
