# src/basic/structs/lend_twice_exercise.mojo
struct Book(Writable):
    var title: String
    var is_lent: Bool
    var times_lent: Int

    def __init__(out self, title: String):
        self.title = title
        self.is_lent = False
        self.times_lent = 0

    def lend(mut self) raises:
        if self.is_lent:
            raise Error("The book is already lent")
        self.is_lent = True
        self.times_lent += 1

    def take_back(mut self):
        self.is_lent = False


def lend_twice(mut book: Book) raises:
    book.lend()
    book.take_back()
    book.lend()


def main() raises:
    var book = Book("Strange Tales")
    lend_twice(book)
    print(book)
