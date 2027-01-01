# src/basic/packages/largest_exercise.mojo
from std.testing import TestSuite, assert_equal, assert_raises

from expenses import Expense


def largest(expenses: List[Expense]) raises -> Expense:
    """Return the expense with the biggest amount."""
    if len(expenses) == 0:
        raise Error("there are no expenses")
    var index = 0
    for i in range(len(expenses)):
        if expenses[i].amount > expenses[index].amount:
            index = i
    return expenses[index].copy()


def test_largest() raises:
    var expenses: List[Expense] = [
        Expense("2027-01-02", "coffee", 4),
        Expense("2027-01-03", "books", 35),
        Expense("2027-01-05", "coffee", 5),
    ]
    assert_equal(largest(expenses).category, "books")


def test_largest_of_nothing() raises:
    with assert_raises(contains="no expenses"):
        _ = largest([])


def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
