# src/basic/structs/book_errors.mojo
# This code will not compile
struct Book(Writable):
    var title: String
    var is_lent: Bool
    var times_lent: Int

    def __init__(out self, title: String):
        self.title = title
        self.is_lent = False
        self.times_lent = 0

    def lend(self):
        self.times_lent += 1


def main():
    var book = Book("Strange Tales")
    book.lend()
