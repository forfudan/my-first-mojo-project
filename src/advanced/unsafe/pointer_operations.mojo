# src/advanced/unsafe/pointer_operations.mojo
from std.memory import Pointer


def main():
    var a = 42
    var p = Pointer(to=a)
    print("Safe dereference:", p[])

    var lst: List[Int] = [1, 2, 3]
    var ptr = lst.unsafe_ptr()
    print("First element: ", ptr[unsafe_offset=0])
    print("Third element: ", ptr.unsafe_offset(2)[unsafe_offset=0])

    # Nothing stops the following line. There is no tenth element.
    print("Out of bounds:  ", ptr[unsafe_offset=9])
