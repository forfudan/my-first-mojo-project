# src/basic/files/exercise/test_file.mojo
from std.testing import TestSuite, assert_equal, assert_raises

from expenses import read_expenses, total

comptime PATH = "src/basic/files/exercise/small.csv"


def write_file(line: String) raises:
    with open(PATH, "w") as file:
        file.write("day,category,amount\n", line, "\n")


def test_one_expense() raises:
    write_file("2027-01-02,coffee,4")
    assert_equal(total(read_expenses(PATH)), 4)


def test_wrong_amount() raises:
    write_file("2027-01-02,coffee,four")
    with assert_raises(contains="line 2"):
        _ = read_expenses(PATH)


def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
