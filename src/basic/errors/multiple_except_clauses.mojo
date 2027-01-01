# src/basic/errors/multiple_except_clauses.mojo
struct DivisionByZero(Writable):
    var dividend: Int

    def __init__(out self, dividend: Int):
        self.dividend = dividend


def divide(x: Int, y: Int) raises DivisionByZero -> Int:
    if y == 0:
        raise DivisionByZero(x)
    return x // y


def main():
    for text in ["5", "0", "five"]:
        try:
            var y = Int(text)
            print("10 //", y, "=", divide(10, y))
        except DivisionByZero as e:
            print("Cannot divide", e.dividend, "by zero")
        except as e:
            print("Cannot convert", repr(text), "to an integer:", e)
