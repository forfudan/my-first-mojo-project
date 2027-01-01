# src/advanced/ownership/destroy_after_last_use.mojo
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
    print("read", a.title)
    print("before the new value")
    a = Notebook("numbers")

    if a.title == "numbers":
        var b = Notebook("letters")
        print("read", b.title)
        print("end of the if block")

    print("read", a.title)
    print("end of main")
