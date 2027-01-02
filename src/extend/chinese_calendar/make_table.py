# src/extend/chinese_calendar/make_table.py
"""Computes the numbers in years.mojo from the positions of the sun and the moon.

It needs the package skyfield (pip install skyfield). On the first run, it
downloads the file de440s.bsp (32 MB) from NASA's JPL into the current folder.
"""

from bisect import bisect_right
from datetime import date, timedelta

from skyfield import almanac
from skyfield.api import load
from skyfield.framelib import ecliptic_frame
from skyfield.searchlib import find_discrete

FIRST_YEAR, LAST_YEAR = 1907, 2056

ts = load.timescale()
planets = load("de440s.bsp")
earth, sun = planets["earth"], planets["sun"]


def solar_sector(t):
    """Divides the path of the sun into 12 sectors of 30 degrees."""
    position = earth.at(t).observe(sun).apparent()
    longitude = position.frame_latlon(ecliptic_frame)[1]
    return (longitude.degrees // 30).astype(int)


solar_sector.step_days = 10


def day_in_china(t):
    """The clocks followed the sun in Beijing before 1929, then UTC+8."""
    utc = t.utc_datetime().replace(tzinfo=None)
    if utc.year < 1929:
        return (utc + timedelta(hours=7, minutes=45, seconds=40)).date()
    return (utc + timedelta(hours=8)).date()


start, end = ts.utc(FIRST_YEAR - 1, 11, 1), ts.utc(LAST_YEAR + 2, 2, 1)
phases = zip(*find_discrete(start, end, almanac.moon_phases(planets)))
new_moons = [day_in_china(t) for t, phase in phases if phase == 0]
sectors = [
    (day_in_china(t), sector)
    for t, sector in zip(*find_discrete(start, end, solar_sector))
]


def month_of(day):
    """The index of the month that contains a day."""
    return bisect_right(new_moons, day) - 1


# Month 11 contains the winter solstice, when sector 9 begins
solstices = [month_of(day) for day, sector in sectors if sector == 9]
with_new_sector = {month_of(day) for day, _ in sectors}

months = []  # (first day, number, is leap, length)
for first, last in zip(solstices, solstices[1:]):
    leap = None
    if last - first == 13:  # the first month without a new sector
        leap = min(i for i in range(first, last) if i not in with_new_sector)
    number = 11
    for i in range(first, last):
        if i > first and i != leap:
            number = number % 12 + 1
        length = (new_moons[i + 1] - new_moons[i]).days
        months.append((new_moons[i], number, i == leap, length))

years = {}
for month in months:
    if month[1] == 1 and not month[2]:
        year = month[0].year
        years[year] = []
    if years:
        years[year].append(month)

codes = []
for year in range(FIRST_YEAR, LAST_YEAR + 1):
    code = (years[year][0][0] - date(year, 1, 21)).days << 17
    for index, (_, number, is_leap, length) in enumerate(years[year]):
        if is_leap:
            code |= number << 13
        if length == 30:
            code |= 1 << index
    codes.append(f"0x{code:06X}")

for i in range(0, len(codes), 8):
    print("    " + ", ".join(codes[i : i + 8]) + ",")
