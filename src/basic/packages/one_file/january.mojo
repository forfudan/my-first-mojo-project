# src/basic/packages/one_file/january.mojo
from expenses import CURRENCY, Expense, total, total_by_category


def main():
    var january: List[Expense] = [
        Expense("2027-01-02", "coffee", 4),
        Expense("2027-01-03", "books", 35),
        Expense("2027-01-05", "coffee", 5),
    ]

    for item in total_by_category(january).items():
        print(item.key, item.value)
    print("total", total(january), CURRENCY)
