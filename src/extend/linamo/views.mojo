# src/extend/linamo/views.mojo
import linamo as la


def main() raises:
    var a = la.matrix[Float64]([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    var v = a[0:2, 1:3]  # A read-only view
    print(v)

    a[0, 1] = 20.0  # Write one element
    a += 100.0  # Add a number to every element
    print(v)
