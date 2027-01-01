# src/extend/linamo/operators.mojo
import linamo as la


def main() raises:
    var a = la.matrix[Float64]([[1.0, 2.0], [3.0, 4.0]])
    var b = la.matrix[Float64]([[5.0, 6.0], [7.0, 8.0]])
    print(a * b)  # Matrix multiplication, the same as `a @ b`
    print(a.mul(b))  # Element-wise multiplication
    print(a**2)  # The same as `a @ a`
    print(a * 10.0 + 1.0)  # With a number, element by element
