# src/apply/matrix/matrix_arithmetic.mojo
"""Adds, subtracts, scales, and multiplies matrices."""

from matmojo import Matrix


def main() raises:
    var a = Matrix([[1.0, 2.0], [3.0, 4.0]])
    var b = Matrix([[5.0, 6.0], [7.0, 8.0]])
    print(a + b)
    print(b - a)
    print(2.0 * a)
    print(a @ b)

    var c = Matrix([[1.0, 2.0, 3.0]])  # one row, three columns
    try:
        print(a @ c)
    except e:
        print("Error:", e)
