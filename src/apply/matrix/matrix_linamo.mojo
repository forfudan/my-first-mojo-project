# src/apply/matrix/matrix_linamo.mojo
"""Solves the problem of the Nine Chapters with the library linamo."""

import linamo as la


def main() raises:
    # m @ x = b, where x is the grain yielded by one bundle of top, middle,
    # and low-grade millet
    var m = la.matrix[Float64](
        [[3.0, 2.0, 1.0], [2.0, 3.0, 1.0], [1.0, 2.0, 3.0]]
    )
    var b = la.matrix[Float64]([[39.0], [34.0], [26.0]])
    print(la.solve(m, b))
