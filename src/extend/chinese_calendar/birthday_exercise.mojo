# src/extend/chinese_calendar/birthday_exercise.mojo
from chinese import ChineseDate, to_chinese
from month import days_in_month


def birthday(born: ChineseDate, chinese_year: Int) raises -> String:
    """Finds the birthday in a Chinese year, as a Gregorian date."""
    var result = String()
    for year in range(chinese_year, chinese_year + 2):
        for month in range(1, 13):
            for day in range(1, days_in_month(year, month) + 1):
                var date = to_chinese(year, month, day)
                if (
                    date.year == chinese_year
                    and date.month == born.month
                    and not date.is_leap
                    and date.day <= born.day
                ):
                    result = String(t"{year}-{month}-{day}")
    return result


def main() raises:
    var born = to_chinese(2000, 7, 1)
    print(born)
    for year in range(2027, 2033):
        print(birthday(born, year))
