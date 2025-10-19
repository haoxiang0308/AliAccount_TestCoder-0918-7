(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* Power and exponent functions *)
  let square x = x *. x
  let cube x = x *. x *. x
  let power x n = 
    let rec pow acc i =
      if i = 0 then acc
      else pow (acc *. x) (i - 1)
    in pow 1.0 n

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then
      failwith "Square root of negative number"
    else
      let rec sqrt_iter guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 1e-15 then
          new_guess
        else
          sqrt_iter new_guess
      in sqrt_iter 1.0

  (* Trigonometric functions *)
  let pi = 3.14159265358979323846
  let sin = sin
  let cos = cos
  let tan x = sin x /. cos x

  (* Convert degrees to radians *)
  let deg_to_rad deg = deg *. pi /. 180.0

  (* Logarithmic functions *)
  let ln = log
  let log10 = log10
  let log_base base x = ln x /. ln base

  (* Absolute value *)
  let abs = abs_float

  (* Maximum and minimum *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* Factorial *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_iter x y =
      if y = 0 then x
      else gcd_iter y (x mod y)
    in
    gcd_iter (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)
end