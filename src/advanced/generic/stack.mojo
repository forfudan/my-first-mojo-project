# src/advanced/generic/stack.mojo
struct Stack[T: Movable & Deinitable](Sized):
    var _items: List[Self.T]

    def __init__(out self):
        self._items = []

    def push(mut self, var item: Self.T):
        self._items.append(item^)

    def pop(mut self) raises -> Self.T:
        if len(self._items) == 0:
            raise Error("The stack is empty")
        return self._items.pop()

    def __len__(self) -> Int:
        return len(self._items)


def main() raises:
    # You leave these pages one after another
    var history = Stack[String]()
    history.push("home")
    history.push("news")
    history.push("weather")

    # You click on "Back"
    var page = history.pop()
    print("Back to:", page)
    print("Pages on the stack:", len(history))

    var numbers = Stack[Int]()
    numbers.push(3)
    print(numbers.pop() + 1)
