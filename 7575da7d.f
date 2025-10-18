C     Fortran subroutine to calculate the dot product of two vectors
      SUBROUTINE CALCULATE_DOT_PRODUCT(VEC1, VEC2, N, RESULT)
      IMPLICIT NONE
      
C     Input parameters
      INTEGER N                    ! Size of vectors
      REAL VEC1(N), VEC2(N)       ! Input vectors
      REAL RESULT                 ! Result of dot product
      
C     Local variables
      INTEGER I
      REAL SUM
      
C     Calculate the dot product
      SUM = 0.0
      DO 10 I = 1, N
         SUM = SUM + VEC1(I) * VEC2(I)
   10 CONTINUE
      
      RESULT = SUM
      
      RETURN
      END

C     Example program demonstrating the use of the subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      
      INTEGER, PARAMETER :: N = 3
      REAL VECTOR1(N), VECTOR2(N), DOT_PRODUCT
      
      DATA VECTOR1 /1.0, 2.0, 3.0/
      DATA VECTOR2 /4.0, 5.0, 6.0/
      
      CALL CALCULATE_DOT_PRODUCT(VECTOR1, VECTOR2, N, DOT_PRODUCT)
      
      PRINT *, 'VECTOR 1: ', VECTOR1
      PRINT *, 'VECTOR 2: ', VECTOR2
      PRINT *, 'DOT PRODUCT: ', DOT_PRODUCT
      
      STOP
      END