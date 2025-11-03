package Math_Operations is
   -- Function to calculate the square of a number
   function Square(X : in Float) return Float;
   
   -- Function to calculate the square root of a number
   function Sqrt(X : in Float) return Float;
   
   -- Function to calculate the power of a number (X^Y)
   function Power(X : in Float; Y : in Integer) return Float;
   
   -- Function to find the maximum of two numbers
   function Max(X, Y : in Float) return Float;
   
   -- Function to find the minimum of two numbers
   function Min(X, Y : in Float) return Float;
   
   -- Function to calculate factorial of a number
   function Factorial(N : in Integer) return Integer;
   
   -- Function to calculate absolute value
   function Abs_Value(X : in Float) return Float;
end Math_Operations;