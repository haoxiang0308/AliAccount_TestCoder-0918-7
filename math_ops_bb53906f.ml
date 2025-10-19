(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* Power function *)
  let power base exp =
    let rec aux acc n =
      if n = 0 then acc
      else aux (acc * base) (n - 1)
    in
    aux 1 exp

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then failwith "Square root of negative number"
    else if x = 0.0 then 0.0
    else
      let rec newton guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 1e-10 then new_guess
        else newton new_guess
      in
      newton 1.0

  (* Factorial *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec aux acc i =
        if i <= 1 then acc
        else aux (acc * i) (i - 1)
      in
      aux 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec aux a b =
      if b = 0 then a
      else aux b (a mod b)
    in
    aux (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Check if a number is prime *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor d =
        if d * d > n then true
        else if n mod d = 0 then false
        else check_divisor (d + 2)
      in
      check_divisor 3

  (* Fibonacci sequence *)
  let fibonacci n =
    let rec aux a b i =
      if i = 0 then a
      else aux b (a + b) (i - 1)
    in
    if n < 0 then failwith "Fibonacci of negative number"
    else aux 0 1 n
end

(* Example usage *)
let () =
  Printf.printf "5 + 3 = %d\n" (MathFunctions.add 5 3);
  Printf.printf "5 - 3 = %d\n" (MathFunctions.subtract 5 3);
  Printf.printf "5 * 3 = %d\n" (MathFunctions.multiply 5 3);
  Printf.printf "6 / 2 = %d\n" (MathFunctions.divide 6 2);
  Printf.printf "2^8 = %d\n" (MathFunctions.power 2 8);
  Printf.printf "sqrt(16.0) = %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "5! = %d\n" (MathFunctions.factorial 5);
  Printf.printf "gcd(48, 18) = %d\n" (MathFunctions.gcd 48 18);
  Printf.printf "lcm(4, 6) = %d\n" (MathFunctions.lcm 4 6);
  Printf.printf "is_prime(17) = %b\n" (MathFunctions.is_prime 17);
  Printf.printf "fibonacci(10) = %d\n" (MathFunctions.fibonacci 10)