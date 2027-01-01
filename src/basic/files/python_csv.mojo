# src/basic/files/python_csv.mojo
from std.python import Python


def main() raises:
    var csv = Python.import_module("csv")
    var builtins = Python.import_module("builtins")

    var file = builtins.open("src/basic/files/quotes.csv")
    for row in csv.DictReader(file):
        var category = String(row["category"])
        var amount = Int(py=row["amount"])
        print(category, amount)
    file.close()
