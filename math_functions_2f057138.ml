(* 数学函数模块 *)
module Math = struct
  (* 基本数学运算 *)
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
  
  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  let atan2 y x = Stdlib.atan2 y x
  
  (* 对数函数 *)
  let log x = Stdlib.log x  (* 自然对数 *)
  let log10 x = Stdlib.log10 x  (* 以10为底的对数 *)
  
  (* 指数函数 *)
  let exp x = Stdlib.exp x
  
  (* 取整函数 *)
  let floor x = Stdlib.floor x
  let ceil x = Stdlib.ceil x
  let round x = 
    let f = floor x in
    let c = ceil x in
    if x -. f < 0.5 then f else c
  
  (* 常量 *)
  let pi = Stdlib.pi
  let e = Stdlib.exp 1.0
end