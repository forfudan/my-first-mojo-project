# src/extend/decimo/decimal_basics.mojo
from decimo import BigDecimal


def main() raises:
    var a = BigDecimal("0.1")
    var b = BigDecimal("0.2")
    print(a + b)
    print(a + b == BigDecimal("0.3"))

    var f = 0.1
    print(BigDecimal.from_float_scalar(f))

    var one = BigDecimal(1)
    var three = BigDecimal(3)
    print(one / three)
    print(one.true_divide(three, precision=50))
