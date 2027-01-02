# src/apply/calendar/friday_exercise.mojo
from month import first_weekday


def main():
    for year in range(2026, 2030):
        var count = 0
        for month in range(1, 13):
            # The 13th is 12 days after the 1st, and 4 is Friday
            if (first_weekday(year, month) + 12) % 7 == 4:
                count += 1
        print(year, count)
