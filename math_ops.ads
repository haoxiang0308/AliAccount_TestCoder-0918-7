package Math_Ops is
   -- Function to add two numbers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two numbers (with division by zero check)
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate power
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
   -- Function to calculate absolute value
   function Absolute_Value(A : Integer) return Integer;
   
   -- Function to calculate square root (integer approximation)
   function Square_Root(A : Integer) return Integer;
   
   -- Function to find maximum of two numbers
   function Max(A, B : Integer) return Integer;
   
   -- Function to find minimum of two numbers
   function Min(A, B : Integer) return Integer;
   
end Math_Ops;