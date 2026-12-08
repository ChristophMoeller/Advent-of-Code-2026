import Day05.Util

namespace Day05

-- Lets write a basic parsing library, just because ....
abbrev Parser (α : Type) : Type := String.Slice → String.Slice × Option α

instance : Applicative Parser where
  map f p := ( Prod.map id (Option.map f) ) ∘ p
  pure x := fun s ↦ (s, pure x)
  seq f x := fun input ↦ match f input with
    | (input1, none) => (input1, none)
    | (input1, some f1) => match (x ()) input1 with
      | (input2, none) => (input2, none)
      | (input2, some x1) => (input2, some (f1 x1))

instance : OrElse (Parser α) where
  orElse p1 p2 := fun input ↦ match p1 input with
    | (_, none) => (p2 ()) input
    | (input1, some v) => (input1, some v)

def char (c : Char) (input : String.Slice) : String.Slice × Option Char :=
  if input.startsWith c then ( input.drop 1, some c ) else ( input, none )

def string (s : String) (input : String.Slice) : String.Slice × Option String :=
  if input.startsWith s then ( input.drop s.length, some s ) else ( input, none )

def digit (input : String.Slice) : String.Slice × Option Nat :=
  if input.startsWith Char.isDigit then (input.drop 1,  some ((input.take 1).toString.toNat!)) else (input, none)

def number (input : String.Slice) : String.Slice × Option Nat :=
  if digits.isEmpty
  then (input, none)
  else (input.drop digits.positions.length, digits.toString.toNat!)
  where
    digits := input.takeWhile Char.isDigit


-- A problem for a smarter future me. "sorry"
def many0
  (p : Parser α)
  (input : String.Slice) : String.Slice × Option (List α)
  :=
  match h2 : p input with
  | (input1, none) => (input, some [])
  | (input1, some v) =>
      have h : sizeOf input1 < sizeOf input := sorry
      (many0 p input1).map id fun ovs ↦ ovs.map fun vs ↦ v :: vs

-- Feels like magic :D
def pdigit : Parser Button := Button.digit <$> (char '[' *> digit <* char ']')
def pmul : Parser Button := Button.mul <$> (string "[*" *> digit <* char ']')
def pdiv : Parser Button := Button.div <$> (string "[/" *> digit <* char ']')
def prep : Parser Button := Button.repl <$> (char '[' *> digit <* char '-') <*> (char '>' *> digit <* char ']')
def poct : Parser Button := (fun _ ↦ Button.oct) <$> (string "[oct]")
def pbksp : Parser Button := (fun _ ↦ Button.bksp) <$> (string "[bksp]")

def parser : Parser (List Button) :=
  many0 ( (many0 (char ' ')) *> ( pdigit <|> pmul <|> pdiv <|> prep <|> poct <|> pbksp ) )



def read (path : System.FilePath) : IO (Option (Array Button)) := do
  let input ← IO.FS.readFile path
  pure ((parser input).snd.map List.toArray)

end Day05
