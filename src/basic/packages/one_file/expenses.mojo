# src/basic/packages/one_file/expenses.mojo
"""Keep a list of expenses and add them up."""

comptime CURRENCY = "EUR"
"""The currency of all amounts."""


@fieldwise_init
struct Expense(Copyable):
    """One purchase."""

    var day: String
    var category: String
    var amount: Int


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
