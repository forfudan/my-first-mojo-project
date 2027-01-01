# src/apply/matrix/magic_square.mojo
"""Checks whether a matrix is a magic square, e.g., the Luo Shu."""

from matmojo import Matrix


def is_magic[dtype: DType](m: Matrix[dtype]) raises -> Bool:
    """Returns True if all rows, columns, and diagonals have the same sum."""
    var n = m.nrows()
    if m.ncols() != n:
        return False

    var row_sums = m @ Matrix[dtype](n, 1, fill=1)  # n x 1
    var col_sums = Matrix[dtype](1, n, fill=1) @ m  # 1 x n
    var target = row_sums[0, 0]
    var diagonal: Scalar[dtype] = 0
    var anti_diagonal: Scalar[dtype] = 0
    for i in range(n):
        if row_sums[i, 0] != target or col_sums[0, i] != target:
            return False
        diagonal += m[i, i]
        anti_diagonal += m[i, n - 1 - i]
    return diagonal == target and anti_diagonal == target


def main() raises:
    var luo_shu = Matrix([[4, 9, 2], [3, 5, 7], [8, 1, 6]])
    print(luo_shu)
    print("Luo Shu is a magic square:", is_magic(luo_shu))

    luo_shu[0, 0] = 2
    luo_shu[0, 2] = 4
    print("After swapping 2 and 4:", is_magic(luo_shu))
