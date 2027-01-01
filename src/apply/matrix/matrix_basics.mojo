# src/apply/matrix/matrix_basics.mojo
"""Creates matrices, reads and writes their elements, and prints them."""

from matmojo import Matrix


def main() raises:
    var a = Matrix([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    var z = Matrix[DType.int32](2, 2)  # a 2x2 matrix of zeros
    print(a)
    print(z)
    print("a has", a.nrows(), "rows and", a.ncols(), "columns")

    a[1, 2] = 60.0
    print("a[1, 2] =", a[1, 2])

    try:
        print(a[2, 0])
    except e:
        print("Error:", e)
