# src/extend/linamo/luo_shu_exercise.mojo
import linamo as la


def is_magic(m: la.Matrix[Int64]) raises -> Bool:
    """Returns True if all rows, columns, and diagonals have the same sum."""
    if m.nrows() != m.ncols():
        return False
    var target = la.trace(m)  # The main diagonal
    return (
        la.all(la.sum(m, axis=0) == target)  # The columns
        and la.all(la.sum(m, axis=1) == target)  # The rows
        and la.trace(m[::-1, :]) == target  # The other diagonal
    )


def main() raises:
    var luo_shu = la.matrix[Int64]([[4, 9, 2], [3, 5, 7], [8, 1, 6]])
    print("Luo Shu is a magic square:", is_magic(luo_shu))
    luo_shu[0, 0] = 2
    luo_shu[0, 2] = 4
    print("After swapping 2 and 4:", is_magic(luo_shu))
