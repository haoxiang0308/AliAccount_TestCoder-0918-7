(* 数学函数模块 *)
module Math = struct
  (* 基本数学运算 *)
  
  (* 计算平方 *)
  let square x = x *. x
  
  (* 计算立方 *)
  let cube x = x *. x *. x
  
  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x
  
  (* 计算两数的最大值 *)
  let max a b = if a >= b then a else b
  
  (* 计算两数的最小值 *)
  let min a b = if a <= b then a else b
  
  (* 计算幂次方 *)
  let power base exp = base ** exp
  
  (* 计算平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Cannot calculate square root of negative number"
    else 
      sqrt x
  
  (* 计算阶乘 *)
  let factorial n =
    let rec aux acc i =
      if i <= 1 then acc
      else aux (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial is not defined for negative numbers"
    else aux 1 n
  
  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))
  
  (* 计算圆的面积 *)
  let circle_area radius = 
    if radius < 0.0 then 
      failwith "Radius cannot be negative"
    else 
      3.141592653589793238 *. (radius ** 2.0)
  
  (* 计算圆的周长 *)
  let circle_circumference radius = 
    if radius < 0.0 then 
      failwith "Radius cannot be negative"
    else 
      2.0 *. 3.141592653589793238 *. radius
  
  (* 检查数字是否为质数 *)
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
end

(* 使用示例 *)
let () =
  print_endline "Math module loaded successfully!";
  print_endline ("Square of 5: " ^ string_of_float (Math.square 5.0));
  print_endline ("Factorial of 5: " ^ string_of_int (Math.factorial 5));
  print_endline ("Is 17 prime? " ^ string_of_bool (Math.is_prime 17));
  print_endline ("Distance between (0,0) and (3,4): " ^ string_of_float (Math.distance 0.0 0.0 3.0 4.0))