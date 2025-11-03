-- Ada package specification for mathematical operations
package Math_Pkg is

   function Add(A, B : Integer) return Integer;
   -- Returns the sum of A and B

   function Subtract(A, B : Integer) return Integer;
   -- Returns the difference of A and B (A - B)

   function Multiply(A, B : Integer) return Integer;
   -- Returns the product of A and B

   function Divide(A, B : Integer) return Integer;
   -- Returns the quotient of A divided by B
   -- Raises Constraint_Error if B is zero

   function Power(Base : Integer; Exponent : Natural) return Integer;
   -- Returns Base raised to the power of Exponent

   function Modulo(A, B : Integer) return Integer;
   -- Returns the remainder of A divided by B
   -- Raises Constraint_Error if B is zero

   function Factorial(N : Natural) return Natural;
   -- Returns the factorial of N

   function GCD(A, B : Integer) return Integer;
   -- Returns the Greatest Common Divisor of A and B

end Math_Pkg;