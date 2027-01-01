# src/extend/linamo/exact_solve.mojo
import linamo as la


def main() raises:
    # 3x + 2y + z = 39, 2x + 3y + z = 34, x + 2y + 3z = 26
    var a = la.matrix[la.Decimal]([[3, 2, 1], [2, 3, 1], [1, 2, 3]])
    var b = la.matrix[la.Decimal]([[39], [34], [26]])
    var x = la.solve(a, b)
    print("Decimal: ", x[0, 0], x[1, 0], x[2, 0])

    var c = la.matrix[la.Rational]([[3, 2, 1], [2, 3, 1], [1, 2, 3]])
    var d = la.matrix[la.Rational]([[39], [34], [26]])
    var y = la.solve(c, d)
    print("Rational:", y[0, 0], y[1, 0], y[2, 0])
