# src/basic/errors/unreachable_except_clause.mojo
struct DivisionByZero(Writable):
    var dividend: Int

    def __init__(out self, dividend: Int):
        self.dividend = dividend


def divide(x: Int, y: Int) raises DivisionByZero -> Int:
    if y == 0:
        raise DivisionByZero(x)
    return x // y


def main():
    try:
        print(divide(10, 0))
    except as e:
        print("Something went wrong:", e)
    except DivisionByZero:
        print("Cannot divide by zero")
