# src/basic/enums/weekday.py
from enum import Enum, auto


class Weekday(Enum):
    MONDAY = auto()
    TUESDAY = auto()
    WEDNESDAY = auto()
    THURSDAY = auto()
    FRIDAY = auto()
    SATURDAY = auto()
    SUNDAY = auto()

    def is_weekend(self) -> bool:
        return self == Weekday.SATURDAY or self == Weekday.SUNDAY

    def next(self) -> "Weekday":
        match self:
            case Weekday.MONDAY: return Weekday.TUESDAY
            case Weekday.TUESDAY: return Weekday.WEDNESDAY
            case Weekday.WEDNESDAY: return Weekday.THURSDAY
            case Weekday.THURSDAY: return Weekday.FRIDAY
            case Weekday.FRIDAY: return Weekday.SATURDAY
            case Weekday.SATURDAY: return Weekday.SUNDAY
            case Weekday.SUNDAY: return Weekday.MONDAY


today = Weekday.FRIDAY
print(today, today.is_weekend())
tomorrow = today.next()
print(tomorrow, tomorrow.is_weekend())
day = Weekday.SUNDAY
print(day == Weekday.SUNDAY, day == today)
print(today.value)
