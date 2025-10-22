-- Ada package for mathematical operations
-- File: jMyvZTV7ic.adb

with Ada.Text_IO; use Ada.Text_IO;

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
         Put_Line("Error: Division by zero!");
         return 0;
      end if;
      return A / B;
   end Divide;

   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      for I in 1..Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Modulo(A, B : Integer) return Integer is
   begin
      if B = 0 then
         Put_Line("Error: Modulo by zero!");
         return 0;
      end if;
      return A mod B;
   end Modulo;

end Math_Operations;