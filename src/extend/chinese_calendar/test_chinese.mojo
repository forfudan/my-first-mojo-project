# src/extend/chinese_calendar/test_chinese.mojo
"""Tests of the table and of the conversion."""

from std.testing import TestSuite, assert_equal, assert_raises, assert_true

from chinese import ChineseDate, to_chinese
from labels import ChineseLabel, NumberLabel
from month import days_in_month


def test_known_days() raises:
    assert_equal(to_chinese(1949, 10, 1), ChineseDate(1949, 8, False, 10))
    assert_equal(to_chinese(2020, 5, 23), ChineseDate(2020, 4, True, 1))
    assert_equal(to_chinese(2025, 7, 25), ChineseDate(2025, 6, True, 1))
    assert_equal(to_chinese(2027, 2, 5), ChineseDate(2026, 12, False, 29))
    assert_equal(to_chinese(2027, 2, 6), ChineseDate(2027, 1, False, 1))
    assert_equal(to_chinese(2033, 12, 22), ChineseDate(2033, 11, True, 1))


def test_no_day_is_missing() raises:
    var last = to_chinese(1907, 12, 31)
    for year in range(1908, 2057):
        for month in range(1, 13):
            for day in range(1, days_in_month(year, month) + 1):
                var date = to_chinese(year, month, day)
                if date.day == 1:  # a new month begins
                    assert_true(last.day == 29 or last.day == 30)
                else:
                    last.day += 1
                    assert_equal(date, last)
                last = date^


def test_days_that_do_not_exist() raises:
    with assert_raises(contains="day 30"):
        _ = to_chinese(2027, 2, 30)
    with assert_raises(contains="1906"):
        _ = to_chinese(1907, 1, 1)


def test_labels() raises:
    assert_equal(ChineseLabel.label(2025, 7, 25), "閏六")  # Leap month 6
    assert_equal(ChineseLabel.label(2033, 12, 22), "閏冬")  # Leap month 11
    assert_equal(NumberLabel.label(2033, 12, 22), "+11 ")
    for month in range(1, 13):
        for day in range(1, days_in_month(2033, month) + 1):
            # Two Chinese characters are 4 columns wide
            assert_equal(
                ChineseLabel.label(2033, month, day).count_codepoints(), 2
            )
            assert_equal(NumberLabel.label(2033, month, day).byte_length(), 4)


def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
