# src/basic/structs/library.py
class Book:
    def __init__(self, title: str):
        self.title = title
        self.is_lent = False
        self.times_lent = 0

    def lend(self):
        if self.is_lent:
            raise ValueError("The book is already lent")
        self.is_lent = True
        self.times_lent += 1

    def take_back(self):
        self.is_lent = False

    def __str__(self) -> str:
        return f"Book(title={self.title}, is_lent={self.is_lent}, times_lent={self.times_lent})"


class Library:
    def __init__(self):
        self.books: list[Book] = []

    def add(self, book: Book):
        self.books.append(book)

    def lend(self, title: str):
        for book in self.books:
            if book.title == title:
                book.lend()
                return
        raise ValueError("We do not have this book")


def main():
    library = Library()
    library.add(Book("Journey to the West"))
    library.add(Book("Strange Tales"))
    library.lend("Strange Tales")
    for book in library.books:
        print(book)


main()
