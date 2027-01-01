# src/basic/errors/unhandled_error_types.mojo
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
        var f = open("divisor.txt", "r")
        var y = Int(f.read())
        f^.close()
        print("10 //", y, "=", divide(10, y))
    except DivisionByZero as e:
        print("Cannot divide", e.dividend, "by zero")
