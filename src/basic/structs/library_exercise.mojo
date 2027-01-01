# src/basic/structs/library_exercise.mojo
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


struct Library:
    var books: List[Book]

    def __init__(out self):
        self.books = []

    def add(mut self, var book: Book):
        self.books.append(book^)

    def lend(mut self, title: String) raises:
        for ref book in self.books:
            if book.title == title:
                book.lend()
                return
        raise Error("We do not have this book")

    def take_back(mut self, title: String) raises:
        for ref book in self.books:
            if book.title == title:
                book.take_back()
                return
        raise Error("We do not have this book")


def main() raises:
    var library = Library()
    library.add(Book("Journey to the West"))
    library.add(Book("Strange Tales"))
    library.lend("Strange Tales")
    library.take_back("Strange Tales")
    for book in library.books:
        print(book)
