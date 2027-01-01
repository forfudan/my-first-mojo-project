# src/extend/linamo/solve_system.mojo
import linamo as la


def main() raises:
    # 3x + 2y + z = 39, 2x + 3y + z = 34, x + 2y + 3z = 26
    var a = la.matrix[Float64]([[3, 2, 1], [2, 3, 1], [1, 2, 3]])
    var b = la.matrix[Float64]([[39], [34], [26]])  # A column, 3x1
    var x = la.solve(a, b)
    print(x)
    print(x[0, 0], x[1, 0], x[2, 0])
    print(la.allclose(a @ x, b))
