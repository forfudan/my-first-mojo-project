# src/basic/iteration/library_exercise.mojo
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

    def __iter__(self) -> LibraryIterator:
        return LibraryIterator(self.books.copy(), 0)


@fieldwise_init
struct LibraryIterator:
    var books: List[Book]
    var index: Int

    def __next__(mut self) raises StopIteration -> Book:
        if self.index == len(self.books):
            raise StopIteration()
        self.index += 1
        return self.books[self.index - 1].copy()


def main():
    var library = Library()
    library.add(Book("Journey to the West"))
    library.add(Book("Strange Tales"))
    for book in library:
        print(book)
