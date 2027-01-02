# src/advanced/ownership/shallow_copy_and_deep_copy.mojo
from std.memory import ArcPointer


struct Buffer(ImplicitlyCopyable, Movable):
    var data: ArcPointer[List[Int]]

    def __init__(out self, var values: List[Int]):
        self.data = ArcPointer(values^)

    # Only this function is written by hand. It creates a new list.
    def copy(self) -> Self:
        return Self(self.data[].copy())


def main():
    var a = Buffer([1, 2, 3])
    var b = a  # Shallow copy: `b` shares the list with `a`
    var c = a.copy()  # Deep copy: `c` has its own list

    b.data[][0] = 999
    print("a[0] =", a.data[][0])
    print("b[0] =", b.data[][0])
    print("c[0] =", c.data[][0])
