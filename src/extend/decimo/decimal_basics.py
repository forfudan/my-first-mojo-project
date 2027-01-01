# src/extend/decimo/decimal_basics.py
from decimal import Decimal, getcontext


def main():
    a = Decimal("0.1")
    b = Decimal("0.2")
    print(a + b)
    print(a + b == Decimal("0.3"))

    f = 0.1
    print(Decimal(f))

    one = Decimal(1)
    three = Decimal(3)
    print(one / three)
    getcontext().prec = 50
    print(one / three)


main()
