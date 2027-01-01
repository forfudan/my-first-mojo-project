# src/advanced/unsafe/allocation.mojo
from std.memory import alloc, dealloc, Layout, unsafe_destroy_n


def main():
    var allocation = alloc(Layout[String](length=3))
    var ptr = allocation.unsafe_ptr()
    for i in range(len(allocation)):
        ptr.unsafe_offset(i).unsafe_write(String("Mojo ") + String(i))

    for s in allocation.unsafe_span():
        print(s)

    unsafe_destroy_n(allocation.unsafe_ptr(), len(allocation))
    dealloc(allocation^)
