# src/apply/calendar/example.mojo
"""Uses the core of the calendar app directly, without the command line."""

from calendar import Calendar


def main() raises:
    # February 2024, with weeks starting on Monday
    Calendar(2024, month=2, monday_first=True).print()

    # The core also works with lines, so a program can use them as it likes
    var lines = Calendar(2024, month=2).lines()
    print("The calendar of February 2024 has", len(lines), "lines.")
