# src/advanced/ownership/governor_plan_copy.mojo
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
    var worker_b = Notebook("a poem")
    var worker_a = Pointer(to=worker_b)

    var worker_c = worker_b.copy()
    print("worker C has", worker_c.title)
    print("worker A reads", worker_a[].title)
