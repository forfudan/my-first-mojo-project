# src/extend/decimo/other_types.mojo
from decimo import BigFloat, Decimal128


def main() raises:
    var a = Decimal128("0.1")
    var b = Decimal128("0.2")
    print(a + b)
    print(Decimal128(1) / Decimal128(3))
    print(Decimal128.MAX())

    var c = BigFloat("0.1")
    var d = BigFloat("0.2")
    print(c + d)
    print(BigFloat(2).sqrt(200))
