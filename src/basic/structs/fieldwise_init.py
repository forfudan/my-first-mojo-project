# src/basic/structs/fieldwise_init.py
from dataclasses import dataclass


@dataclass
class Point:
    x: int
    y: int


def main():
    print(Point(1, 2))
    print(Point(x=3, y=4))


main()
