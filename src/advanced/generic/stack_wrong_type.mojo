# src/advanced/generic/stack_wrong_type.mojo
# This code does not compile.
struct Stack[T: Movable & Deinitable]:
    var _items: List[Self.T]

    def __init__(out self):
        self._items = []

    def push(mut self, var item: Self.T):
        self._items.append(item^)


def main():
    var numbers = Stack[Int]()
    numbers.push("home")
