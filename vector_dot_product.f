C     Fortran subprogram to calculate vector dot product
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
C
C     Calculate the dot product of two vectors A and B
C
C     Parameters:
C     N      - Size of the vectors
C     A      - First vector
C     B      - Second vector
C     RESULT - Result of the dot product
C
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
C
      RESULT = 0.0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END
C
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
C
C     Initialize test vectors
      DO I = 1, N
         A(I) = REAL(I)
         B(I) = REAL(I * 2)
      END DO
C
C     Call the dot product subroutine
      CALL DOT_PRODUCT_VEC(N, A, B, RESULT)
C
C     Print the result
      PRINT *, 'Dot product result: ', RESULT
C
C     Expected result: 1*2 + 2*4 + 3*6 + 4*8 + 5*10 = 2 + 8 + 18 + 32 + 50 = 110
      PRINT *, 'Expected result: 110'
C
      STOP
      END