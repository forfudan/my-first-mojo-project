# src/extend/chinese_calendar/pack.mojo
"""Packs the year 2025 into one integer, and unpacks it again."""


def main():
    var lengths = [30, 29, 30, 29, 29, 30, 29, 30, 29, 30, 30, 30, 29]
    var new_year = 8  # 29 January is 8 days after 21 January
    var leap_month = 6

    # Pack
    var code = new_year << 17
    code = code | (leap_month << 13)
    for index in range(len(lengths)):
        if lengths[index] == 30:
            code = code | (1 << index)
    print(code, hex(code), bin(code))

    # Unpack
    print(code >> 17)
    print((code >> 13) & 0b1111)
    for index in range(13):
        print(29 + ((code >> index) & 1), end=" ")
    print()
