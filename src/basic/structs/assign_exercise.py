# src/basic/structs/assign_exercise.py
from dataclasses import dataclass


@dataclass
class Point:
    x: int
    y: int


def main():
    a = Point(1, 2)
    b = a
    b.x = 10
    print(a, b)


main()
