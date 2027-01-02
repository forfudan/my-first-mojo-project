# src/extend/chinese_calendar/years.mojo
"""The table of the Chinese years, and the type that reads its numbers."""

from std.bit import pop_count
from std.builtin.globals import global_constant

from month import is_leap_year

comptime FIRST_YEAR = 1907
comptime LAST_YEAR = 2056

# One number for each year. It is computed by make_table.py.
comptime YEARS: Array[UInt32, LAST_YEAR - FIRST_YEAR + 1] = [
    0x2E056A, 0x180B59, 0x025752, 0x280752, 0x12DB25, 0x380B25, 0x200A4B, 0x0AB4AB,
    0x3002AD, 0x1A056B, 0x044B69, 0x2A0DA9, 0x16FD92, 0x3C0E92, 0x240D25, 0x0EBA4D,
    0x340A56, 0x1E02B6, 0x0695B5, 0x2E06D4, 0x180EA9, 0x045E92, 0x280E92, 0x12CD26,
    0x36052B, 0x200A57, 0x0AB2B6, 0x300B5A, 0x1C06D4, 0x066EC9, 0x2A0749, 0x14F693,
    0x3A0A93, 0x24052B, 0x0CCA5B, 0x320AAD, 0x1E056A, 0x089B55, 0x2E0BA4, 0x180B49,
    0x025A93, 0x280A95, 0x10F52D, 0x360536, 0x200AAD, 0x0CB5AA, 0x3005B2, 0x1A0DA5,
    0x067D4A, 0x2C0D4A, 0x150A95, 0x380A97, 0x240556, 0x0ECAB5, 0x320AD5, 0x1E06D2,
    0x088EA5, 0x2E0EA5, 0x18064A, 0x006C97, 0x260A9B, 0x12F55A, 0x36056A, 0x200B69,
    0x0CB752, 0x320B52, 0x1A0B25, 0x04964B, 0x2A0A4B, 0x1514AB, 0x3802AD, 0x22056D,
    0x0ECB69, 0x340DA9, 0x1E0D92, 0x089D25, 0x2E0D25, 0x195A4D, 0x3C0A56, 0x2602B6,
    0x10C5B5, 0x3606D5, 0x200EA9, 0x0CBE92, 0x320E92, 0x1C0D26, 0x046A56, 0x280A57,
    0x1514D6, 0x3A035A, 0x2206D5, 0x0EB6C9, 0x340749, 0x1E0693, 0x06952B, 0x2C052B,
    0x160A5B, 0x02555A, 0x26056A, 0x10FB55, 0x380BA4, 0x220B49, 0x0ABA93, 0x300A95,
    0x1A052D, 0x048AAD, 0x280AB5, 0x1535AA, 0x3A05D2, 0x240DA5, 0x0EDD4A, 0x340D4A,
    0x1E0C95, 0x08952E, 0x2C0556, 0x160AB5, 0x0255B2, 0x2806D2, 0x10CEA5, 0x360725,
    0x20064B, 0x0AAC97, 0x2E0CAB, 0x1A055A, 0x046AD6, 0x2A0B69, 0x157752, 0x3A0B52,
    0x240B25, 0x0EDA4B, 0x320A4B, 0x1C04AB, 0x06A55B, 0x2C05AD, 0x160B6A, 0x025B52,
    0x280D92, 0x12FD25, 0x360D25, 0x200A55, 0x0AB4AD, 0x3004B6, 0x1805B5, 0x046DAA,
    0x2A0EC9, 0x171E92, 0x3A0E92, 0x240D26, 0x0ECA56, 0x320A57,
]


@fieldwise_init
struct ChineseYear(Copyable):
    """A year of the Chinese calendar, packed into one integer."""

    var code: Int

    def new_year(self) -> Int:
        """Returns the number of days from 21 January to the New Year."""
        return self.code >> 17

    def leap_month(self) -> Int:
        """Returns the number of the leap month, or 0 if there is none."""
        return (self.code >> 13) & 0b1111

    def months(self) -> Int:
        """Returns the number of months, 12 or 13."""
        return 13 if self.leap_month() != 0 else 12

    def month_length(self, index: Int) -> Int:
        """Returns the length of a month, 29 or 30 (index 0 is month 1)."""
        return 29 + ((self.code >> index) & 1)

    def days(self) -> Int:
        """Returns the number of days of the whole year."""
        return 29 * self.months() + pop_count(self.code & 0b1_1111_1111_1111)


def years_fit(years: Array[UInt32, LAST_YEAR - FIRST_YEAR + 1]) -> Bool:
    """Returns True if each year ends where the next one begins."""
    for i in range(len(years) - 1):
        var this = ChineseYear(Int(years[i]))
        var next = ChineseYear(Int(years[i + 1]))
        var days = 365 + Int(is_leap_year(FIRST_YEAR + i))
        if this.new_year() + this.days() != days + next.new_year():
            return False
    return True


def chinese_year(year: Int) raises -> ChineseYear:
    """Reads a year from the table."""
    comptime assert years_fit(YEARS), "two years do not fit together"
    if not (FIRST_YEAR <= year <= LAST_YEAR):
        raise Error("There is no data for the Chinese year ", year, ".")
    ref years = global_constant[YEARS]()
    return ChineseYear(Int(years[year - FIRST_YEAR]))
