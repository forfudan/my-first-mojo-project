# src/advanced/ownership/first_look_reference.mojo
struct Notebook(Copyable):
    var title: String

    def __init__(out self, title: String):
        self.title = title
        print(self.title, "is created")

    def __init__(out self, *, copy: Self):
        self.title = copy.title + " (copy)"
        print(self.title, "is created")

    def __deinit__(deinit self):
        print(self.title, "is destroyed")


def main():
    var a = Notebook("poems")
    ref r = a
    print("read", a.title)
    print("still here")
    print("read", r.title)
    print("end of main")
