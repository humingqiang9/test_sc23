package body Algebraic_Ops_2J0ALesNf4ng is
   -- Function to add two numbers
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   -- Function to divide two numbers
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   -- Function to calculate power
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Natural := Natural(abs Exponent);
   begin
      -- Handle positive integer exponents
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      -- Handle negative exponents
      if Exponent < 0.0 then
         Result := 1.0 / Result;
      end if;
      
      return Result;
   end Power;
   
   -- Function to calculate square root using Newton's method
   function Sqrt(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Temp : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Temp := X;
            X := 0.5 * (X + Value / X);  -- Newton's method
            exit when abs (X - Temp) < Tolerance;
         end loop;
         return X;
      end if;
   end Sqrt;
   
   -- Function to find maximum of two numbers
   function Max(A, B : Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   -- Function to find minimum of two numbers
   function Min(A, B : Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
   
   -- Function to calculate absolute value
   function Abs_Value(Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Abs_Value;
end Algebraic_Ops_2J0ALesNf4ng;