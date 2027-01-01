# src/basic/structs/book.py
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


def main():
    book = Book("Strange Tales")
    book.lend()
    book.take_back()
    book.lend()
    print(book)

    try:
        book.lend()
    except ValueError as e:
        print(e)


main()
