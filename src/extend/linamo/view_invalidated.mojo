# src/extend/linamo/view_invalidated.mojo
# This code does not compile
import linamo as la


def main() raises:
    var a = la.matrix[Float64]([[1.0, 2.0], [3.0, 4.0]])
    var v = a[0:1, :]
    a = la.zeros[Float64](2, 2)  # `a` gets a new block of memory
    print(v)
