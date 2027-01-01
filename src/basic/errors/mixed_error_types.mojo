# src/basic/errors/mixed_error_types.mojo
struct DivisionByZero(Writable):
    var dividend: Int

    def __init__(out self, dividend: Int):
        self.dividend = dividend


def divide(x: Int, y: Int) raises DivisionByZero -> Int:
    if y == 0:
        raise DivisionByZero(x)
    return x // y


def main():
    for text in ["0", "five"]:
        try:
            var y = Int(text)
            print("10 //", y, "=", divide(10, y))
        except as e:
            print("Something went wrong:", e)
            print("Dividend:", e.dividend)
