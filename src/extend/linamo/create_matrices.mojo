# src/extend/linamo/create_matrices.mojo
import linamo as la


def main() raises:
    var a = la.matrix[Float64]([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    print(a)
    print(la.zeros[Float64](2, 3))
    print(la.eye[Float64](3))
    print("a has", a.nrows(), "rows and", a.ncols(), "columns")
