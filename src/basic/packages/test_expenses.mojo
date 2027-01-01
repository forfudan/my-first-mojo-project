# src/basic/packages/test_expenses.mojo
from std.testing import TestSuite, assert_equal

from expenses import Expense, total, total_by_category


def test_total() raises:
    var expenses: List[Expense] = [
        Expense("2027-01-02", "coffee", 4),
        Expense("2027-01-03", "books", 35),
    ]
    assert_equal(total(expenses), 39)


def test_total_of_nothing() raises:
    assert_equal(total([]), 0)


def test_same_category_twice() raises:
    var expenses: List[Expense] = [
        Expense("2027-01-02", "coffee", 4),
        Expense("2027-01-05", "coffee", 5),
    ]
    assert_equal(total_by_category(expenses)["coffee"], 9)


def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
