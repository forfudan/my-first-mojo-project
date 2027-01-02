# src/advanced/generic/peek_exercise.mojo
struct Stack[T: Copyable & Deinitable](Sized):
    var _items: List[Self.T]

    def __init__(out self):
        self._items = []

    def push(mut self, var item: Self.T):
        self._items.append(item^)

    def pop(mut self) raises -> Self.T:
        if len(self._items) == 0:
            raise Error("The stack is empty")
        return self._items.pop()

    def peek(self) raises -> Self.T:
        if len(self._items) == 0:
            raise Error("The stack is empty")
        return self._items[len(self._items) - 1].copy()

    def __len__(self) -> Int:
        return len(self._items)


def main() raises:
    var history = Stack[String]()
    history.push("home")
    history.push("news")
    print(history.peek(), len(history))
    print(history.pop(), len(history))
    print(history.peek(), len(history))
