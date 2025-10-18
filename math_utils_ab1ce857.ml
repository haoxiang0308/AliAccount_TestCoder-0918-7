(* OCaml模块：封装数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x < 0.0 then -.x else x

  (* 计算两个数的最大值 *)
  let max x y = if x > y then x else y

  (* 计算两个数的最小值 *)
  let min x y = if x < y then x else y

  (* 计算幂运算 *)
  let power base exp = 
    base ** exp

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then invalid_arg "factorial: negative input"
    else fact 1 n

  (* 计算两点之间的距离 *)
  let distance (x1, y1) (x2, y2) =
    sqrt (((x2 -. x1) ** 2.) +. ((y2 -. y1) ** 2.))

  (* 判断一个数是否为质数 *)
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

  (* 计算圆的面积 *)
  let circle_area radius =
    Float.pi *. (radius ** 2.)

  (* 计算圆的周长 *)
  let circle_circumference radius =
    2. *. Float.pi *. radius
end

(* 使用示例 *)
let () =
  print_endline "数学模块测试:";
  Printf.printf "平方 (5.0): %f\n" (Math.square 5.0);
  Printf.printf "立方 (3.0): %f\n" (Math.cube 3.0);
  Printf.printf "绝对值 (-7.5): %f\n" (Math.abs (-7.5));
  Printf.printf "最大值 (10.0, 5.0): %f\n" (Math.max 10.0 5.0);
  Printf.printf "最小值 (10.0, 5.0): %f\n" (Math.min 10.0 5.0);
  Printf.printf "幂运算 (2.0^8.0): %f\n" (Math.power 2.0 8.0);
  Printf.printf "阶乘 (5): %d\n" (Math.factorial 5);
  Printf.printf "两点距离 ((0.0,0.0) 到 (3.0,4.0)): %f\n" (Math.distance (0.0, 0.0) (3.0, 4.0));
  Printf.printf "是否为质数 (17): %b\n" (Math.is_prime 17);
  Printf.printf "圆面积 (半径=5.0): %f\n" (Math.circle_area 5.0);
  Printf.printf "圆周长 (半径=5.0): %f\n" (Math.circle_circumference 5.0)