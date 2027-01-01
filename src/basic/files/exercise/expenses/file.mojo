# src/basic/files/exercise/expenses/file.mojo
"""Read expenses from a file."""

from .expense import Expense


def read_expenses(path: String) raises -> List[Expense]:
    """Read one expense from each line after the header."""
    var text: String
    with open(path, "r") as file:
        text = file.read()

    var expenses: List[Expense] = []
    for number, line in enumerate(text.splitlines(), start=1):
        if number == 1:
            continue
        try:
            var cells = line.split(",")
            if len(cells) != 3:
                raise Error("expected 3 values")
            expenses.append(
                Expense(String(cells[0]), String(cells[1]), Int(cells[2]))
            )
        except as e:
            raise Error(t"{path}, line {number}: {e}")
    return expenses^
