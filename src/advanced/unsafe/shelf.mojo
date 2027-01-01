# src/advanced/unsafe/shelf.mojo
from std.memory import alloc, dealloc, Allocation, Layout, unsafe_destroy_n


struct Shelf:
    var _memory: Allocation[String]

    def __init__(out self, length: Int):
        self._memory = alloc(Layout[String](length=length))
        for i in range(length):
            self._memory.unsafe_ptr().unsafe_offset(i).unsafe_write("empty")

    def __deinit__(deinit self):
        # Every slot holds a string since `__init__()`
        unsafe_destroy_n(self._memory.unsafe_ptr(), len(self._memory))
        dealloc(self._memory^)
        print("The memory is freed")

    def __getitem__(self, i: Int) -> String:
        return self._memory.unsafe_span()[i]

    def __setitem__(mut self, i: Int, var value: String):
        self._memory.unsafe_span()[i] = value^


def main():
    var shelf = Shelf(3)
    shelf[0] = "poems"
    shelf[2] = "novels"
    for i in range(3):
        print(shelf[i])
    print("end of main")
