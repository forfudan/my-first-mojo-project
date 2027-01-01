# src/extend/decimo/int_overflow.mojo
from decimo import BigInt


def main():
    var a = 1234567890123456789
    var b = 12
    print(a, "*", b, "=", a * b)
    print(a, "*", b, "=", BigInt(a) * BigInt(b))
    print(a, "*", b, "=", BigInt(a * b))
