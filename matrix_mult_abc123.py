import numpy as np

def matrix_multiplication_demo():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("NumPy Matrix Multiplication Demo")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication using @ operator (Python 3.5+)
    result = matrix_a @ matrix_b
    print("\nResult of A @ B:")
    print(result)
    
    # Alternative method using np.dot()
    result_dot = np.dot(matrix_a, matrix_b)
    print("\nResult using np.dot(A, B):")
    print(result_dot)
    
    # Verify both methods give the same result
    print("\nBoth methods give the same result:", np.array_equal(result, result_dot))
    
    # Additional example with random matrices
    print("\n" + "=" * 35)
    print("Random Matrix Example:")
    
    # Generate random matrices
    rand_matrix_1 = np.random.rand(3, 4)
    rand_matrix_2 = np.random.rand(4, 2)
    
    rand_result = rand_matrix_1 @ rand_matrix_2
    
    print(f"Random matrix 1 shape: {rand_matrix_1.shape}")
    print(f"Random matrix 2 shape: {rand_matrix_2.shape}")
    print(f"Result shape: {rand_result.shape}")
    print("\nResult of random matrix multiplication:")
    print(rand_result)

if __name__ == "__main__":
    matrix_multiplication_demo()