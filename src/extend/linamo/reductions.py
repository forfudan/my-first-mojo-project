# src/extend/linamo/reductions.py
import numpy as np


def main():
    x = np.array([[1.0, 2.0, 3.0], [5.0, 6.0, 10.0]])
    print(np.sum(x))  # All elements
    print(np.sum(x, axis=0))  # Combine the rows: one sum for each column
    print(np.mean(x, axis=1))  # Combine the columns: one mean for each row

    big = x > 4.0  # A mask of booleans
    print(big)
    print(np.any(big), np.all(big))

    mu = np.mean(x, axis=0)  # Shape (3,)
    print(x - mu)  # Broadcasting: subtract the mean of each column


main()
