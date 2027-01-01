# src/advanced/ownership/copies_exercise.mojo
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


def show(var n: Notebook):
    print("show", n.title)


def main():
    var a = Notebook("poems")
    var b = Notebook("numbers")
    show(a.copy())
    show(a.copy())

    var shelf: List[Notebook] = []
    shelf.append(a.copy())
    shelf.append(b.copy())
    print("read", shelf[0].title, "and", shelf[1].title)
