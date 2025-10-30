(* Definición de un tipo algebraico en OCaml para representar formas *)
type forma = 
  | Circulo of float (* radio *)
  | Rectangulo of float * float (* ancho y alto *)
  | Triangulo of float * float * float (* tres lados *)
  | Cuadrado of float (* lado *)

(* Ejemplo de funciones que operan con el tipo forma *)
let area forma = 
  match forma with
  | Circulo r -> 3.14159 *. r *. r
  | Rectangulo (ancho, alto) -> ancho *. alto
  | Triangulo (a, b, c) -> 
      (* Fórmula de Herón para calcular el área de un triángulo *)
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Cuadrado lado -> lado *. lado

let ejemplo_formas = [
  Circulo 5.0;
  Rectangulo (4.0, 6.0);
  Triangulo (3.0, 4.0, 5.0);
  Cuadrado 4.0
]