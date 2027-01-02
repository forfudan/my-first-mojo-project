# src/extend/chinese_calendar/festival_exercise.mojo
from calendar import Calendar
from chinese import to_chinese
from labels import DayLabel
from years import chinese_year


struct FestivalLabel(DayLabel):
    """The names of four Chinese festivals."""

    comptime HAS_ROW = True

    @staticmethod
    def label(year: Int, month: Int, day: Int) raises -> String:
        var date = to_chinese(year, month, day)
        if date.is_leap:
            return "    "
        if date.month == 1 and date.day == 1:
            return "春節"
        if date.month == 5 and date.day == 5:
            return "端午"
        if date.month == 8 and date.day == 15:
            return "中秋"
        if date.month == 12:
            var info = chinese_year(date.year)
            if date.day == info.month_length(info.months() - 1):
                return "除夕"
        return "    "


def main() raises:
    Calendar[FestivalLabel](2027, month=2).print()
