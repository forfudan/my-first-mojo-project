# src/advanced/ownership/destroy_in_list.mojo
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
    print("before the assignment")
    shelf[0] = Notebook("letters")
    print("after the assignment")
    print("read", shelf[1].title)
    print("end of main")
