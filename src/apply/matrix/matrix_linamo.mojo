# src/apply/matrix/matrix_linamo.mojo
"""The same ideas with the library linamo, and a few things that it adds."""

import linamo as la


def main() raises:
    # A matrix, a view of some of its elements, and a transpose
    var a = la.matrix[Float64]([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    print(a[0:2, 1:3])
    print(a.transpose())

    # The problem of the Nine Chapters: m @ x = b, where x is the grain
    # yielded by one bundle of top, middle, and low-grade millet
    var m = la.matrix[Float64](
        [[3.0, 2.0, 1.0], [2.0, 3.0, 1.0], [1.0, 2.0, 3.0]]
    )
    var b = la.matrix[Float64]([[39.0], [34.0], [26.0]])
    print(la.solve(m, b))
    print(la.det(m))

    # Any type of element, e.g., integers that never overflow
    var fib = la.matrix[la.BInt]([[1, 1], [1, 0]])
    print((fib**100)[0, 0])
