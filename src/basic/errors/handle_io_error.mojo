# src/basic/errors/handle_io_error.mojo
from std.io import IOError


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
    except IOError as e:
        print("Cannot read the file:", e)
    except as e:
        print("Cannot convert the text to an integer:", e)
