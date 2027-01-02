# src/extend/chinese_calendar/chinese.mojo
"""The `ChineseDate` type, and the conversion from the Gregorian calendar."""

from month import days_in_month
from years import chinese_year


@fieldwise_init
struct ChineseDate(Copyable, Equatable, Writable):
    """A day in the Chinese calendar."""

    var year: Int
    var month: Int  # 1 to 12
    var is_leap: Bool  # True for a day in the leap month
    var day: Int


def ordinal(year: Int, month: Int, day: Int) -> Int:
    """Numbers the days, like `date.toordinal()` in Python."""
    var y = year - 1
    var days = 365 * y + y // 4 - y // 100 + y // 400
    for m in range(1, month):
        days += days_in_month(year, m)
    return days + day


def to_chinese(year: Int, month: Int, day: Int) raises -> ChineseDate:
    """Converts a date of the Gregorian calendar."""
    if not (1 <= month <= 12):
        raise Error("The month must be between 1 and 12.")
    if not (1 <= day <= days_in_month(year, month)):
        raise Error("This month does not have a day ", day, ".")

    # Days since the New Year. Before it, we are still in the old year.
    var number = year
    var info = chinese_year(number)
    var new_year = ordinal(number, 1, 21) + info.new_year()
    var days = ordinal(year, month, day) - new_year
    if days < 0:
        number -= 1
        info = chinese_year(number)
        days += info.days()

    # Take away the months that are over
    var index = 0
    while days >= info.month_length(index):
        days -= info.month_length(index)
        index += 1

    # After the leap month, the numbers are one behind the index
    var leap = info.leap_month()
    if leap == 0 or index < leap:
        return ChineseDate(number, index + 1, False, days + 1)
    return ChineseDate(number, index, index == leap, days + 1)
