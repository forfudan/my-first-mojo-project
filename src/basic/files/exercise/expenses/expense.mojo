# src/basic/files/exercise/expenses/expense.mojo
"""The type `Expense`."""

comptime CURRENCY = "EUR"
"""The currency of all amounts."""


@fieldwise_init
struct Expense(Copyable):
    """One purchase."""

    var day: String
    var category: String
    var amount: Int
