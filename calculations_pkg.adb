package body Calculations_Pkg is
   
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Exp    : Integer := Integer(Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent = Float(Exp) then
         -- Integer exponent
         if Exp >= 0 then
            for I in 1..Exp loop
               Result := Result * Base;
            end loop;
         else
            -- Negative exponent
            Result := 1.0 / Power(Base, Float(-Exp));
         end if;
      else
         -- For non-integer exponents, we'll use the basic approach
         -- In a real implementation, you might want to use a math library
         raise Program_Error with "Non-integer exponents not implemented";
      end if;
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Temp : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         Temp := X;
         X := 0.5 * (X + Value / X);  -- Newton's method
         exit when abs(X - Temp) < Tolerance;
      end loop;
      
      return X;
   end Square_Root;
   
   function Max(A, B : Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;

end Calculations_Pkg;