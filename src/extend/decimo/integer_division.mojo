# src/extend/decimo/integer_division.mojo
from decimo import BigInt


def main() raises:
    var x = -7
    var y = 2
    print(x / y, x // y, x % y)

    var a = BigInt(-7)
    var b = BigInt(2)
    print(a / b, a // b, a % b)
    print(a.truncate_divide(b), a.truncate_modulo(b))
