# src/extend/chinese_calendar/new_years.mojo
"""Prints when the Chinese New Year is."""

from years import chinese_year


def main() raises:
    for year in range(2025, 2031):
        var day = 21 + chinese_year(year).new_year()
        if day <= 31:
            print(year, "January", day)
        else:
            print(year, "February", day - 31)
