# src/extend/linamo/solve_system.py
import numpy as np


def main():
    # 3x + 2y + z = 39, 2x + 3y + z = 34, x + 2y + 3z = 26
    a = np.array([[3, 2, 1], [2, 3, 1], [1, 2, 3]], dtype=np.float64)
    b = np.array([39, 34, 26], dtype=np.float64)  # A vector, shape (3,)
    x = np.linalg.solve(a, b)
    print(x)
    print(x[0], x[1], x[2])
    print(np.allclose(a @ x, b))


main()
