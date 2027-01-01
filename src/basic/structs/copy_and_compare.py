# src/basic/structs/copy_and_compare.py
from copy import deepcopy
from dataclasses import dataclass


@dataclass
class Point:
    x: int
    y: int


def main():
    a = Point(1, 2)
    b = deepcopy(a)
    print(a == b)
    b.x = 10
    print(a, b)
    print(a == b)


main()
