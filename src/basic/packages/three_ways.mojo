# src/basic/packages/three_ways.mojo
import expenses
from expenses import report
from expenses.expense import Expense


def main():
    var january: List[Expense] = [
        Expense("2027-01-02", "coffee", 4),
        Expense("2027-01-03", "books", 35),
    ]
    print(expenses.total(january))
    print(report.total(january))
