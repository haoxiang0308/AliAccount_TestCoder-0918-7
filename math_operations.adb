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
      Abs_Exponent : Natural := Natural(Exponent);
   begin
      if Exponent < 0 then
         raise Constraint_Error with "Negative exponent not supported";
      end if;
      
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
   begin
      if N < 0 then
         raise Constraint_Error with "Negative factorial not supported";
      end if;
      
      for I in 1 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Modulo(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Modulo by zero";
      end if;
      return A mod B;
   end Modulo;

   function Is_Prime(N : Integer) return Boolean is
   begin
      if N <= 1 then
         return False;
      end if;
      
      if N = 2 then
         return True;
      end if;
      
      if N mod 2 = 0 then
         return False;
      end if;
      
      for I in 3 .. N - 1 loop
         if N mod I = 0 then
            return False;
         end if;
      end loop;
      
      return True;
   end Is_Prime;

   function Greatest_Common_Divisor(A, B : Integer) return Integer is
      Temp_A : Integer := A;
      Temp_B : Integer := B;
      Remainder : Integer;
   begin
      while Temp_B /= 0 loop
         Remainder := Temp_A mod Temp_B;
         Temp_A := Temp_B;
         Temp_B := Remainder;
      end loop;
      return Temp_A;
   end Greatest_Common_Divisor;

   function Least_Common_Multiple(A, B : Integer) return Integer is
   begin
      if A = 0 or B = 0 then
         return 0;
      end if;
      return (A * B) / Greatest_Common_Divisor(A, B);
   end Least_Common_Multiple;
end Math_Operations;