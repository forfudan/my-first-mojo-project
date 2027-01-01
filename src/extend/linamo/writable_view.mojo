# src/extend/linamo/writable_view.mojo
import linamo as la


def main() raises:
    var a = la.matrix[Float64]([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    var v = a[0:2, 1:3]  # A read-only view
    var w = a.view_mut(slice(0, 2), slice(0, 2))  # A writable view
    w.set(0.0)  # Set all elements of the view to zero
    print(a)
    print(v)  # Still valid, and it sees the change
