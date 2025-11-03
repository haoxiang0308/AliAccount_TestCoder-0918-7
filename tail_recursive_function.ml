(* A tail-recursive function to calculate the factorial of a number *)
let factorial n =
  let rec factorial_helper acc i =
    if i <= 1 then acc
    else factorial_helper (acc * i) (i - 1)
  in
  if n < 0 then invalid_arg "factorial: negative input"
  else factorial_helper 1 n

(* Example usage *)
let () =
  print_int (factorial 5);  (* This will print 120 *)
  print_newline ()