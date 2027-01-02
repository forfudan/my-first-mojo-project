# src/apply/calendar/compare_exercise.mojo
from std.python import Python

from month import days_in_month, first_weekday


def main() raises:
    var py_calendar = Python.import_module("calendar")
    var errors = 0
    for year in range(1583, 2401):
        for month in range(1, 13):
            var expected = py_calendar.monthrange(year, month)
            var weekday = Int(py=expected[0])
            var days = Int(py=expected[1])
            if (
                first_weekday(year, month) != weekday
                or days_in_month(year, month) != days
            ):
                print("Different:", year, month)
                errors += 1
    print("Differences:", errors)
