# src/extend/decimo/fractions_basics.mojo
from decimo import BigDecimal, Rational


def main() raises:
    var a = Rational(1, 3)
    var b = Rational(1, 6)
    print(a + b)
    print(a * 3 == 1)
    print(Rational(3, -6))

    var pi = Rational(BigDecimal.pi(30))
    print(pi.limit_denominator(1000))
