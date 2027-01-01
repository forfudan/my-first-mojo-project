# src/basic/files/exercise/expenses/report.mojo
"""Functions that add up expenses."""

from .expense import Expense


def total(expenses: List[Expense]) -> Int:
    """Return the sum of all amounts."""
    var result = 0
    for e in expenses:
        result += e.amount
    return result


def total_by_category(expenses: List[Expense]) -> Dict[String, Int]:
    """Return the sum of the amounts of each category."""
    var result: Dict[String, Int] = {}
    for e in expenses:
        result[e.category] = result.get(e.category, 0) + e.amount
    return result^
