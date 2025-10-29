(* OCaml模块：封装数学函数 *)
module MathFunctions = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent

  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x

  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else Stdlib.log x

  let log10 x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else Stdlib.log10 x

  (* 指数函数 *)
  let exp x = Stdlib.exp x

  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* 阶乘函数（整数） *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 判断是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in
      check_divisor 3

  (* 圆周率常量 *)
  let pi = Stdlib.pi

  (* 自然对数的底 *)
  let e = Stdlib.exp 1.0
end

(* 一些便捷函数，直接在顶层定义 *)
let ( +. ) = MathFunctions.add
let ( -. ) = MathFunctions.subtract
let ( *. ) = MathFunctions.multiply
let ( /. ) = MathFunctions.divide
let ( ** ) = MathFunctions.power

(* 示例用法 *)
let example () =
  Printf.printf "PI = %f\n" MathFunctions.pi;
  Printf.printf "E = %f\n" MathFunctions.e;
  Printf.printf "2 + 3 = %f\n" (MathFunctions.add 2.0 3.0);
  Printf.printf "5 - 2 = %f\n" (MathFunctions.subtract 5.0 2.0);
  Printf.printf "4 * 6 = %f\n" (MathFunctions.multiply 4.0 6.0);
  Printf.printf "8 / 2 = %f\n" (MathFunctions.divide 8.0 2.0);
  Printf.printf "2^3 = %f\n" (MathFunctions.power 2.0 3.0);
  Printf.printf "sqrt(16) = %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "sin(pi/2) = %f\n" (MathFunctions.sin (MathFunctions.pi /. 2.0));
  Printf.printf "factorial(5) = %d\n" (MathFunctions.factorial 5);
  Printf.printf "is_prime 17 = %b\n" (MathFunctions.is_prime 17)

(* 运行示例 *)
(* example () *)