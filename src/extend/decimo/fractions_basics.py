# src/extend/decimo/fractions_basics.py
import math
from fractions import Fraction


def main():
    a = Fraction(1, 3)
    b = Fraction(1, 6)
    print(a + b)
    print(a * 3 == 1)
    print(Fraction(3, -6))

    pi = Fraction(math.pi)
    print(pi.limit_denominator(1000))


main()
