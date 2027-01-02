# src/extend/chinese_calendar/labels.mojo
"""Labels that can be printed below the days of a calendar."""

from chinese import to_chinese


trait DayLabel:
    """A label for each day. It is always 4 columns wide."""

    comptime HAS_ROW: Bool

    @staticmethod
    def label(year: Int, month: Int, day: Int) raises -> String:
        ...


struct NoLabel(DayLabel):
    """No labels: the calendar has no rows for them."""

    comptime HAS_ROW = False

    @staticmethod
    def label(year: Int, month: Int, day: Int) raises -> String:
        return ""


struct NumberLabel(DayLabel):
    """The Chinese date in digits."""

    comptime HAS_ROW = True

    @staticmethod
    def label(year: Int, month: Int, day: Int) raises -> String:
        var date = to_chinese(year, month, day)
        var text = String(date.day)
        if date.day == 1:
            if date.is_leap:
                text = String(t"+{date.month}")
            else:
                text = String(t"{date.month}/1")
        return text.ascii_ljust(4)


struct ChineseLabel(DayLabel):
    """The Chinese date in Chinese characters."""

    comptime HAS_ROW = True

    @staticmethod
    def label(year: Int, month: Int, day: Int) raises -> String:
        var date = to_chinese(year, month, day)
        if date.day == 1:
            var months = [
                "正", "二", "三", "四", "五", "六",
                "七", "八", "九", "十", "冬", "臘",
            ]
            var name = months[date.month - 1]
            return "閏" + name if date.is_leap else name + "月"
        if date.day == 20:
            return "二十"
        if date.day == 30:
            return "三十"
        var tens = ["初", "十", "廿"]
        var ones = ["一", "二", "三", "四", "五", "六", "七", "八", "九", "十"]
        return tens[(date.day - 1) // 10] + ones[(date.day - 1) % 10]
