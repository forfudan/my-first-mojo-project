# src/basic/enums/enum_sizes.py
import sys
from enum import Enum, auto


class Weekday(Enum):
    MONDAY = auto()
    TUESDAY = auto()


print("Weekday.MONDAY:", sys.getsizeof(Weekday.MONDAY))
print("int 7:         ", sys.getsizeof(7))
print("None:          ", sys.getsizeof(None))
