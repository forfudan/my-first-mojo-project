# src/advanced/unsafe/raw_shelf.mojo
from std.memory.alloc import unsafe_alloc


struct RawShelf(Copyable):
    var _memory: Pointer[Int, MutUnsafeUntrackedOrigin]

    def __init__(out self, length: Int):
        self._memory = unsafe_alloc[Int](length)
        for i in range(length):
            self._memory.unsafe_offset(i).unsafe_write(0)

    def __deinit__(deinit self):
        self._memory.unsafe_free()
        print("The memory is freed")

    def __getitem__(self, i: Int) -> Int:
        return self._memory[unsafe_offset=i]

    def __setitem__(mut self, i: Int, value: Int):
        self._memory[unsafe_offset=i] = value


def main():
    var a = RawShelf(3)
    var b = a.copy()
    b[0] = 7
    print("a:", a[0])
    _ = a^  # `a` is destroyed here
    print("b:", b[0])
    _ = b^  # `b` is destroyed here
    print("end of main")
