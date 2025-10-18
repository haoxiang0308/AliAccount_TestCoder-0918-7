(* OCaml模块：封装常用数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x

  (* 计算两数的最大值 *)
  let max x y = if x >= y then x else y

  (* 计算两数的最小值 *)
  let min x y = if x <= y then x else y

  (* 计算幂运算 *)
  let power base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = x ** 0.5

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    fact 1 n

  (* 计算圆的面积 *)
  let circle_area radius = 3.14159 *. (square radius)

  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 = sqrt (((x2 -. x1) ** 2.) +. ((y2 -. y1) ** 2.))

  (* 将角度转换为弧度 *)
  let degrees_to_radians deg = deg *. (3.14159 /. 180.0)

  (* 将弧度转换为角度 *)
  let radians_to_degrees rad = rad *. (180.0 /. 3.14159)
end