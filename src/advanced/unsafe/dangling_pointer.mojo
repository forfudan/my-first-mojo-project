# src/advanced/unsafe/dangling_pointer.mojo
struct Notebook:
    var title: String

    def __init__(out self, var title: String):
        self.title = title^

    def __deinit__(deinit self):
        print(self.title, "is destroyed")


def main():
    var a = Notebook("poems")
    var p = Pointer(to=a).unsafe_origin_cast[MutUnsafeUntrackedOrigin]()
    print("before the last look")
    print("read", p[].title)
    print("end of main")
