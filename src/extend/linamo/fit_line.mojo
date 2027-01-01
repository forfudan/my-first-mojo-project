# src/extend/linamo/fit_line.mojo
import linamo as la


def main() raises:
    # The height y of a bean sprout in cm on the days x = 1, 2, 3, 4, 5
    # We look for a and b, so that y is close to a + b * x
    var m = la.matrix[Float64](
        [[1, 1], [1, 2], [1, 3], [1, 4], [1, 5]]
    )  # A column of ones for a, and a column of x for b
    var y = la.matrix[Float64]([[2.1], [3.9], [6.2], [7.8], [10.1]])
    var c = la.lstsq(m, y)
    print("a =", c[0, 0])
    print("b =", c[1, 0])
