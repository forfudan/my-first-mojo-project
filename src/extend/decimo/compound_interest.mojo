# src/extend/decimo/compound_interest.mojo
from decimo import BigDecimal, RoundingMode


def main() raises:
    var balance = BigDecimal("1000.00")
    var rate = BigDecimal("0.05")
    for _ in range(10):
        balance = balance * (1 + rate)
    print(balance)
    print(balance.round(2))

    var price = BigDecimal("2.665")
    print(price.round(2))
    print(price.round(2, RoundingMode.ROUND_HALF_UP))
