package body Math_Operations is
   
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      Exp : Integer := Exponent;
   begin
      if Exp < 0 then
         raise Constraint_Error with "Negative exponent not supported";
      end if;
      
      for I in 1..Exp loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;
   
   function Square_Root(Value : Integer) return Float is
      X : Float := Float(Value);
      Y : Float := 1.0;
      Tolerance : constant Float := 0.00001;
   begin
      if Value < 0 then
         raise Constraint_Error with "Square root of negative number not supported";
      end if;
      
      while abs(X - Y) > Tolerance loop
         X := (X + Y) / 2.0;
         Y := Float(Value) / X;
      end loop;
      return X;
   end Square_Root;

end Math_Operations;