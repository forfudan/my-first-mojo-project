# src/extend/linamo/fibonacci_matrix.mojo
import linamo as la


def main() raises:
    var f = la.matrix[Int64]([[1, 1], [1, 0]])
    print("Int64:", (f**100)[0, 1])  # Overflows silently

    var g = la.matrix[la.BInt]([[1, 1], [1, 0]])
    print("BInt: ", (g**100)[0, 1])
