# src/extend/linamo/numpy_views.py
import numpy as np


def main():
    a = np.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    v = a[0:2, 1:3]  # A view, which can be written
    v[0, 0] = 99.0
    print(a)


main()
