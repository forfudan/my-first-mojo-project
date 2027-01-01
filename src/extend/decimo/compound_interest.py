# src/extend/decimo/compound_interest.py
from decimal import ROUND_HALF_UP, Decimal


def main():
    balance = Decimal("1000.00")
    rate = Decimal("0.05")
    for _ in range(10):
        balance = balance * (1 + rate)
    print(balance)
    print(round(balance, 2))

    price = Decimal("2.665")
    print(round(price, 2))
    print(price.quantize(Decimal("0.01"), rounding=ROUND_HALF_UP))


main()
