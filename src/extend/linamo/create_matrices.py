# src/extend/linamo/create_matrices.py
import numpy as np


def main():
    a = np.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    print(a)
    print(np.zeros((2, 3)))
    print(np.eye(3))
    print("a has", a.shape[0], "rows and", a.shape[1], "columns")


main()
