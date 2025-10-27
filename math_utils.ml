(* OCaml数学工具模块 *)
module MathUtils = struct
  (* 基础运算 *)
  let add x y = x + y
  let sub x y = x - y
  let mul x y = x * y
  let div x y = 
    if y = 0 then failwith "Division by zero"
    else x / y
  
  (* 平方和立方 *)
  let square x = x * x
  let cube x = x * x * x
  
  (* 平方根 - 仅对整数版本 *)
  let isqrt x = int_of_float (sqrt (float_of_int x))
  
  (* 最大公约数 *)
  let rec gcd a b =
    if b = 0 then abs a
    else gcd b (a mod b)
  
  (* 最小公倍数 *)
  let lcm a b = 
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)
  
  (* 检查是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisors i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisors (i + 2)
      in
      check_divisors 3
  
  (* 质因数分解 *)
  let prime_factors n =
    let rec factorize n acc i =
      if n = 1 then acc
      else if n mod i = 0 then factorize (n / i) (i :: acc) i
      else factorize n acc (i + 1)
    in
    factorize n [] 2 |> List.rev
  
  (* 斐波那契数列 *)
  let fibonacci n =
    let rec fib a b i =
      if i = 0 then a
      else fib b (a + b) (i - 1)
    in
    fib 0 1 n
  
  (* 统计函数 *)
  let sum lst = List.fold_left (+) 0 lst
  let average lst = 
    match lst with
    | [] -> 0
    | _ -> (sum lst) / (List.length lst)
  
  (* 数组操作 *)
  let array_sum arr = Array.fold_left (+) 0 arr
  let array_max arr = 
    if Array.length arr = 0 then failwith "Empty array"
    else Array.fold_left max (arr.(0)) arr
end

(* 示例用法 *)
let () =
  Printf.printf "Testing MathUtils module:\n";
  Printf.printf "GCD of 48 and 18: %d\n" (MathUtils.gcd 48 18);
  Printf.printf "LCM of 4 and 6: %d\n" (MathUtils.lcm 4 6);
  Printf.printf "Is 17 prime? %B\n" (MathUtils.is_prime 17);
  Printf.printf "Prime factors of 60: %s\n" (String.concat ", " (List.map string_of_int (MathUtils.prime_factors 60)));
  Printf.printf "10th Fibonacci number: %d\n" (MathUtils.fibonacci 10);
  Printf.printf "Sum of [1;2;3;4;5]: %d\n" (MathUtils.sum [1;2;3;4;5]);
  Printf.printf "Average of [1;2;3;4;5]: %d\n" (MathUtils.average [1;2;3;4;5])