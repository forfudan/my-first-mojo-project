# src/extend/linamo/integer_matrix.mojo
import linamo as la


def main() raises:
    var k = la.matrix([[1, 2], [3, 4]])  # The elements are integers
    print(k)
    print(k // 2)  # Rounds down
    var f = k.astype[Float64]()
    print(f / 2)
