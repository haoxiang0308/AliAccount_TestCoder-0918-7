package body Math_Operations is
   -- Function to calculate the square of a number
   function Square(X : in Float) return Float is
   begin
      return X * X;
   end Square;
   
   -- Function to calculate the square root of a number
   function Sqrt(X : in Float) return Float is
      Guess : Float := X;
      Tolerance : constant Float := 0.0001;
   begin
      if X < 0.0 then
         return 0.0;
      elsif X = 0.0 then
         return 0.0;
      else
         loop
            if abs(Guess * Guess - X) < Tolerance then
               exit;
            end if;
            Guess := (Guess + X / Guess) / 2.0;
         end loop;
         return Guess;
      end if;
   end Sqrt;
   
   -- Function to calculate the power of a number (X^Y)
   function Power(X : in Float; Y : in Integer) return Float is
      Result : Float := 1.0;
      Exp : Integer := Y;
   begin
      if Y < 0 then
         return 1.0 / Power(X, -Y);
      else
         for I in 1..Y loop
            Result := Result * X;
         end loop;
         return Result;
      end if;
   end Power;
   
   -- Function to find the maximum of two numbers
   function Max(X, Y : in Float) return Float is
   begin
      if X > Y then
         return X;
      else
         return Y;
      end if;
   end Max;
   
   -- Function to find the minimum of two numbers
   function Min(X, Y : in Float) return Float is
   begin
      if X < Y then
         return X;
      else
         return Y;
      end if;
   end Min;
   
   -- Function to calculate factorial of a number
   function Factorial(N : in Integer) return Integer is
      Result : Integer := 1;
   begin
      if N < 0 then
         return 0;
      else
         for I in 1..N loop
            Result := Result * I;
         end loop;
         return Result;
      end if;
   end Factorial;
   
   -- Function to calculate absolute value
   function Abs_Value(X : in Float) return Float is
   begin
      if X < 0.0 then
         return -X;
      else
         return X;
      end if;
   end Abs_Value;
end Math_Operations;