# src/extend/linamo/operators.py
import numpy as np


def main():
    a = np.array([[1.0, 2.0], [3.0, 4.0]])
    b = np.array([[5.0, 6.0], [7.0, 8.0]])
    print(a @ b)  # Matrix multiplication
    print(a * b)  # Element-wise multiplication
    print(np.linalg.matrix_power(a, 2))  # The same as `a @ a`
    print(a * 10.0 + 1.0)  # With a number, element by element


main()
