(* 随机命名的OCaml数学模块 *)
module RandomMathModule = struct
  (* 三角函数 *)
  let sine x = sin x
  let cosine x = cos x
  let tangent x = tan x
  
  (* 双曲函数 *)
  let sinh x = sinh x
  let cosh x = cosh x
  let tanh x = tanh x
  
  (* 指数和对数 *)
  let exp x = exp x
  let log_nat x = log x  (* 自然对数 *)
  let log_base base value = (log value) /. (log base)
  
  (* 四舍五入和取整 *)
  let round x = 
    if x >= 0.0 then floor (x +. 0.5) 
    else ceil (x -. 0.5)
  let floor x = floor x
  let ceil x = ceil x
  
  (* 符号函数 *)
  let sign x = 
    if x > 0.0 then 1.0 
    else if x < 0.0 then -1.0 
    else 0.0
  
  (* 距离计算 *)
  let distance_2d x1 y1 x2 y2 = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)
  
  (* 角度转换 *)
  let deg_to_rad deg = deg *. (acos (-1.0)) /. 180.0
  let rad_to_deg rad = rad *. 180.0 /. (acos (-1.0))
  
  (* 线性插值 *)
  let lerp a b t = a +. (b -. a) *. t
  
  (* 夹取函数 *)
  let clamp min_val max_val x = 
    if x < min_val then min_val
    else if x > max_val then max_val
    else x
  
  (* 判断是否在范围内 *)
  let in_range min_val max_val x = 
    x >= min_val && x <= max_val
  
  (* 生成随机数在指定范围内 *)
  let random_in_range min_val max_val = 
    Random.init (int_of_float (Sys.time () *. 1000.0));  (* 使用当前时间作为种子 *)
    min_val +. (Random.float (max_val -. min_val))
  
  (* 常数 *)
  let pi = 4.0 *. atan 1.0
  let e = exp 1.0
end

(* 使用示例 *)
let () =
  Printf.printf "Testing RandomMathModule:\n";
  Printf.printf "Sine of pi/2: %f\n" (RandomMathModule.sine (RandomMathModule.pi /. 2.0));
  Printf.printf "Natural log of e: %f\n" (RandomMathModule.log_nat RandomMathModule.e);
  Printf.printf "Log base 10 of 100: %f\n" (RandomMathModule.log_base 10.0 100.0);
  Printf.printf "Rounded value of 3.7: %f\n" (RandomMathModule.round 3.7);
  Printf.printf "Distance between (0,0) and (3,4): %f\n" (RandomMathModule.distance_2d 0.0 0.0 3.0 4.0);
  Printf.printf "90 degrees in radians: %f\n" (RandomMathModule.deg_to_rad 90.0);
  Printf.printf "Pi radians in degrees: %f\n" (RandomMathModule.rad_to_deg RandomMathModule.pi);
  Printf.printf "Linear interpolation (0 to 10, t=0.5): %f\n" (RandomMathModule.lerp 0.0 10.0 0.5);
  Printf.printf "Clamped value of 15 (range 0-10): %f\n" (RandomMathModule.clamp 0.0 10.0 15.0);
  Printf.printf "Is 5 in range [1, 10]? %B\n" (RandomMathModule.in_range 1.0 10.0 5.0);
  Printf.printf "Random number between 1 and 10: %f\n" (RandomMathModule.random_in_range 1.0 10.0)