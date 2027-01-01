# src/advanced/unsafe/copy_shelf.mojo
from std.memory import alloc, dealloc, Allocation, Layout, unsafe_destroy_n


struct Shelf(Copyable):
    var _memory: Allocation[String]

    def __init__(out self, length: Int):
        self._memory = alloc(Layout[String](length=length))
        for i in range(length):
            self._memory.unsafe_ptr().unsafe_offset(i).unsafe_write("empty")

    def __init__(out self, *, copy: Self):
        var length = len(copy._memory)
        self._memory = alloc(Layout[String](length=length))
        for i in range(length):
            self._memory.unsafe_ptr().unsafe_offset(i).unsafe_write(copy[i])

    def __deinit__(deinit self):
        # Every slot holds a string since `__init__()`
        unsafe_destroy_n(self._memory.unsafe_ptr(), len(self._memory))
        dealloc(self._memory^)

    def __getitem__(self, i: Int) -> String:
        return self._memory.unsafe_span()[i]

    def __setitem__(mut self, i: Int, var value: String):
        self._memory.unsafe_span()[i] = value^


def main():
    var a = Shelf(3)
    a[0] = "poems"
    var b = a.copy()
    b[0] = "novels"
    print("a:", a[0])
    print("b:", b[0])
