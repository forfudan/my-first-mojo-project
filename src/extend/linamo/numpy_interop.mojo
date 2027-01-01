# src/extend/linamo/numpy_interop.mojo
from std.python import Python
import linamo as la


def main() raises:
    var np = Python.import_module("numpy")
    var arr = np.array([[1.0, 2.0], [3.0, 4.0]])
    var a = la.from_numpy[Float64](arr)  # Copies the elements into Mojo
    a[0, 0] = 100.0
    print(arr)  # Unchanged

    var back = la.to_numpy(la.inv(a))  # Copies the elements into NumPy
    print(back.shape, back.dtype)
    print(np.linalg.inv(back))
