# src/extend/linamo/fibonacci_matrix.py
import numpy as np


def main():
    f = np.array([[1, 1], [1, 0]], dtype=np.int64)
    print("int64:", np.linalg.matrix_power(f, 100)[0, 1])  # Overflows silently

    g = np.array([[1, 1], [1, 0]], dtype=object)  # Python's int
    print("int:  ", np.linalg.matrix_power(g, 100)[0, 1])


main()
