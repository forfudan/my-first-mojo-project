# src/basic/packages/report_from_file.mojo
from expenses import Expense, total_by_category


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


def main() raises:
    var expenses = read_expenses("src/basic/packages/expenses.csv")

    with open("src/basic/packages/totals.csv", "w") as file:
        file.write("category,total\n")
        for item in total_by_category(expenses).items():
            file.write(item.key, ",", item.value, "\n")

    with open("src/basic/packages/totals.csv", "r") as file:
        print(file.read())
