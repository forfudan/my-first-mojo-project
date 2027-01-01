# src/basic/errors/multiple_except_clauses.py
class DivisionByZero(Exception):
    def __init__(self, dividend: int):
        super().__init__(f"DivisionByZero(dividend={dividend})")
        self.dividend = dividend


def divide(x: int, y: int) -> int:
    if y == 0:
        raise DivisionByZero(x)
    return x // y


def main():
    for text in ["5", "0", "five"]:
        try:
            y = int(text)
            print("10 //", y, "=", divide(10, y))
        except DivisionByZero as e:
            print("Cannot divide", e.dividend, "by zero")
        except Exception as e:
            print("Cannot convert", repr(text), "to an integer:", e)


main()
