# src/advanced/ownership/output_exercise.mojo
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


def look(n: Notebook):
    print("look at", n.title)


def keep(var n: Notebook):
    print("keep", n.title)


def main():
    var a = Notebook("poems")
    var b = Notebook("numbers")
    look(b)
    keep(a.copy())
    var c = b^
    print("read", a.title)
    print("read", c.title)
    print("end of main")
