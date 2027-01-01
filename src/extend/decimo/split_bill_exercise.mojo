# src/extend/decimo/split_bill_exercise.mojo
from decimo import BigDecimal, RoundingMode


def split_bill(total: BigDecimal, n: Int) raises -> List[BigDecimal]:
    """Splits `total` into `n` parts in cents, which add up to `total`."""
    var share = (total / n).round(2, RoundingMode.ROUND_DOWN)
    var parts = List[BigDecimal]()
    for _ in range(n - 1):
        parts.append(share.copy())
    parts.append(total - share * (n - 1))  # The rest goes to the last one
    return parts^


def main() raises:
    var total = BigDecimal("100.00")
    var parts = split_bill(total, 3)
    var paid = BigDecimal("0.00")
    for part in parts:
        print(part)
        paid += part
    print("Paid:", paid)
