# src/apply/matrix/view_invalidated_by_write.mojo
# This code will not compile
from matmojo import Matrix


def main() raises:
    var a = Matrix([[1.0, 2.0], [3.0, 4.0]])
    var t = a.transpose()
    a[0, 1] = 9.0  # change the matrix while `t` is still in use
    print(t)
