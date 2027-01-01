# src/extend/linamo/fit_line.py
import numpy as np


def main():
    # The height y of a bean sprout in cm on the days x = 1, 2, 3, 4, 5
    # We look for a and b, so that y is close to a + b * x
    m = np.array(
        [[1, 1], [1, 2], [1, 3], [1, 4], [1, 5]], dtype=np.float64
    )  # A column of ones for a, and a column of x for b
    y = np.array([2.1, 3.9, 6.2, 7.8, 10.1])
    c = np.linalg.lstsq(m, y)[0]
    print("a =", c[0])
    print("b =", c[1])


main()
