# src/apply/matrix/matrix_view.mojo
"""Views share the elements of a matrix: slices and the transpose."""

from matmojo import Matrix


def main() raises:
    var a = Matrix([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])

    var s = a[0:2, 1:3]  # rows 0 and 1, columns 1 and 2
    print(s)
    print("strides:", s.strides(), "offset:", s.offset())

    var t = a.transpose()  # rows become columns
    print(t)
    print("strides:", t.strides(), "offset:", t.offset())

    # A matrix can be multiplied by a view directly
    print(a @ t)

    # To add a view, copy it into a matrix first
    print(s.to_matrix() + a[0:2, 0:2].to_matrix())

    # Once the views are no longer used, `a` can be changed again
    a[0, 0] = 100.0
    print(a)
