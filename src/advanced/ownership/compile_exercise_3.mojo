# src/advanced/ownership/compile_exercise_3.mojo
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
    var shelf: List[Notebook] = [Notebook("poems"), Notebook("numbers")]
    var mine = shelf[0]^
    print("read", mine.title)
