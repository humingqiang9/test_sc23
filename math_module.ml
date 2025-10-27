(* OCaml模块封装数学函数 *)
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
  
  (* 开方运算 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y
  
  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  
  (* 反三角函数 *)
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  
  (* 对数函数 *)
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x  (* 以10为底的对数 *)
  
  (* 指数函数 *)
  let exp x = exp x
  
  (* 取模运算 *)
  let modulo x y = 
    if y = 0.0 then failwith "Modulo by zero"
    else mod_float x y
  
  (* 阶乘 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc *. float_of_int i) (i - 1)
      in fact 1.0 n
  
  (* 圆周率 *)
  let pi = 3.14159265358979323846
  
  (* e (自然对数的底) *)
  let e = 2.71828182845904523536
end

(* 示例用法 *)
let () =
  Printf.printf "Testing MathFunctions module:\n";
  Printf.printf "Addition: 5.0 + 3.0 = %f\n" (MathFunctions.add 5.0 3.0);
  Printf.printf "Subtraction: 5.0 - 3.0 = %f\n" (MathFunctions.subtract 5.0 3.0);
  Printf.printf "Multiplication: 5.0 * 3.0 = %f\n" (MathFunctions.multiply 5.0 3.0);
  Printf.printf "Division: 10.0 / 2.0 = %f\n" (MathFunctions.divide 10.0 2.0);
  Printf.printf "Power: 2.0^3 = %f\n" (MathFunctions.power 2.0 3.0);
  Printf.printf "Square root of 16: %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "Absolute value of -5: %f\n" (MathFunctions.abs (-5.0));
  Printf.printf "Sine of pi/2: %f\n" (MathFunctions.sin (MathFunctions.pi /. 2.0));
  Printf.printf "Natural log of e: %f\n" (MathFunctions.log MathFunctions.e);
  Printf.printf "Factorial of 5: %f\n" (MathFunctions.factorial 5)