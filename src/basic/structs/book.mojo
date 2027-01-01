# src/basic/structs/book.mojo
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


def main() raises:
    var book = Book("Strange Tales")
    book.lend()
    book.take_back()
    book.lend()
    print(book)

    try:
        book.lend()
    except e:
        print(e)
