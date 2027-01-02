# src/extend/chinese_calendar/month.mojo
"""Functions on dates, and the `Month` type that draws one month."""

from labels import DayLabel

comptime INNER_WIDTH = 37
"""The width of a box, without the two borders."""


def is_leap_year(year: Int) -> Bool:
    """Returns True if the year is a leap year."""
    return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)


def days_in_month(year: Int, month: Int) -> Int:
    """Returns the number of days in a month (1 = January)."""
    if month == 2 and is_leap_year(year):
        return 29
    var days = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
    return days[month - 1]


def first_weekday(year: Int, month: Int) -> Int:
    """Returns the weekday of the first day of a month (0 = Monday)."""
    var y = year - 1
    var weekday = (y + y // 4 - y // 100 + y // 400) % 7  # January 1st
    for m in range(1, month):
        weekday = (weekday + days_in_month(year, m)) % 7
    return weekday


struct Month:
    """A month of a year, which can draw itself in a box."""

    var year: Int
    var month: Int  # 1 = January
    var days: Int
    var first_weekday: Int  # 0 = Monday

    def __init__(out self, year: Int, month: Int):
        self.year = year
        self.month = month
        self.days = days_in_month(year, month)
        self.first_weekday = first_weekday(year, month)

    def name(self) -> String:
        """Returns the short name of the month, e.g., "Feb"."""
        var names = [
            "Jan", "Feb", "Mar", "Apr", "May", "Jun",
            "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
        ]
        return names[self.month - 1]

    def lines[L: DayLabel](self, monday_first: Bool) raises -> List[String]:
        """Returns the lines of the box, always with six weeks."""
        var lines = List[String]()
        lines.append("┌" + "─" * INNER_WIDTH + "┐")
        lines.append("│" + self.name().ascii_center(INNER_WIDTH) + "│")
        if monday_first:
            lines.append("│  Mon  Tue  Wed  Thu  Fri  Sat  Sun  │")
        else:
            lines.append("│  Sun  Mon  Tue  Wed  Thu  Fri  Sat  │")

        # The column of the first day: 0 is the first column of the week
        var column = self.first_weekday
        if not monday_first:
            column = (column + 1) % 7
        var row = "  " + "     " * column
        var label_row = row
        for day in range(1, self.days + 1):
            row += String(day).ascii_ljust(5)  # each day takes 5 columns
            comptime if L.HAS_ROW:
                label_row += L.label(self.year, self.month, day) + " "
            column += 1
            if column == 7:  # the end of a week
                lines.append("│" + row + "│")
                row = "  "
                comptime if L.HAS_ROW:
                    lines.append("│" + label_row + "│")
                    label_row = "  "
                column = 0
        if column != 0:  # the last week is not full
            lines.append("│" + row + "     " * (7 - column) + "│")
            comptime if L.HAS_ROW:
                lines.append("│" + label_row + "     " * (7 - column) + "│")

        # Fill up to six weeks, so that all boxes have the same height
        while len(lines) < 9 + 6 * Int(L.HAS_ROW):
            lines.append("│" + " " * INNER_WIDTH + "│")
        lines.append("└" + "─" * INNER_WIDTH + "┘")
        return lines^
