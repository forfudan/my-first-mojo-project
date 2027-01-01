# src/extend/linamo/integer_matrix_solve.mojo
# This code does not compile
import linamo as la


def main() raises:
    var k = la.matrix([[1, 2], [3, 4]])
    var b = la.matrix([[5], [6]])
    print(la.solve(k, b))
