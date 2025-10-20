C     Fortran subroutine to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT(A, B, N, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      RETURN
      END
      
C     Example program to demonstrate the dot product subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 3)
      REAL A(N), B(N), RESULT
      
      A(1) = 1.0
      A(2) = 2.0
      A(3) = 3.0
      
      B(1) = 4.0
      B(2) = 5.0
      B(3) = 6.0
      
      CALL DOT_PRODUCT(A, B, N, RESULT)
      
      PRINT *, 'Dot product result: ', RESULT
      
      STOP
      END