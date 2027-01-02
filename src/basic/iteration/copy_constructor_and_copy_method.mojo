# src/basic/iteration/copy_constructor_and_copy_method.mojo
struct Money(ImplicitlyCopyable, Movable):
    var amount: Int

    def __init__(out self, amount: Int):
        self.amount = amount

    # This is the copy constructor. `var b = a` calls this function.
    def __init__(out self, *, copy: Self):
        print("The copy constructor is called.")
        self.amount = copy.amount

    # This is the `copy()` method. `var c = a.copy()` calls this function.
    # We make it different on purpose: it adds 1 to the amount.
    def copy(self) -> Self:
        print("The copy() method is called.")
        return Self(self.amount + 1)


def main():
    var a = Money(100)
    var b = a
    var c = a.copy()
    print("a =", a.amount)
    print("b =", b.amount)
    print("c =", c.amount)
