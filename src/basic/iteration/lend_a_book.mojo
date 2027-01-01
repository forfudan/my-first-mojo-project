# src/basic/iteration/lend_a_book.mojo
struct Book(Copyable, Writable):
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

    def __enter__(mut self) raises -> String:
        self.lend()
        return self.title

    def __exit__(mut self):
        self.take_back()


def read(mut book: Book) raises:
    with book as title:
        print("Reading", title)
        print(book)
        raise Error("The coffee is cold")


def main():
    var book = Book("Strange Tales")
    try:
        read(book)
    except e:
        print(e)
    print(book)
