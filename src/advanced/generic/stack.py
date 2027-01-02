# src/advanced/generic/stack.py
class Stack[T]:
    def __init__(self):
        self._items: list[T] = []

    def push(self, item: T):
        self._items.append(item)

    def pop(self) -> T:
        if len(self._items) == 0:
            raise IndexError("The stack is empty")
        return self._items.pop()

    def __len__(self) -> int:
        return len(self._items)


def main():
    # You leave these pages one after another
    history = Stack[str]()
    history.push("home")
    history.push("news")
    history.push("weather")

    # You click on "Back"
    page = history.pop()
    print("Back to:", page)
    print("Pages on the stack:", len(history))

    numbers = Stack[int]()
    numbers.push(3)
    print(numbers.pop() + 1)


main()
