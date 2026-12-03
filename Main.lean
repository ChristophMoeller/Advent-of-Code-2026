import Day01
import Day02
import Day03


def main (args : List String) : IO Unit :=
  let day := String.toInt! args[0]!
  match day with
  | 1 => Day01.print_solution
  | 2 => Day02.print_solution
  | 3 => Day03.print_solution
  | _ => IO.println "Not solved yet"
