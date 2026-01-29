(* Функция для проверки четности числа *)
let is_even n =
  n mod 2 = 0

(* Альтернативная рекурсивная реализация *)
let rec is_even_recursive n =
  if n = 0 then true
  else if n = 1 then false
  else is_even_recursive (n - 2)
