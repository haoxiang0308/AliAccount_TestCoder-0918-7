package Math_Ops is
   -- Function to add two numbers
   function Add (A, B : Integer) return Integer;
   
   -- Function to subtract two numbers
   function Subtract (A, B : Integer) return Integer;
   
   -- Function to multiply two numbers
   function Multiply (A, B : Integer) return Integer;
   
   -- Function to divide two numbers (with division by zero check)
   function Divide (A, B : Integer) return Float;
   
   -- Function to calculate power of a number
   function Power (Base : Integer; Exponent : Integer) return Integer;
   
   -- Function to calculate absolute value
   function Absolute_Value (A : Integer) return Integer;
end Math_Ops;

package body Math_Ops is
   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract (A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide (A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;
   
   function Power (Base : Integer; Exponent : Integer) return Integer is
      Result : Integer := 1;
      Abs_Exponent : Integer := Exponent;
   begin
      if Exponent < 0 then
         raise Constraint_Error with "Negative exponents not supported";
      end if;
      
      for I in 1 .. Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;
   
   function Absolute_Value (A : Integer) return Integer is
   begin
      if A < 0 then
         return -A;
      else
         return A;
      end if;
   end Absolute_Value;
end Math_Ops;