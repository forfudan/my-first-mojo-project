# src/basic/enums/shape.py
from dataclasses import dataclass


@dataclass
class Point:
    pass


@dataclass
class Circle:
    r: float


@dataclass
class Rect:
    w: float
    h: float


Shape = Point | Circle | Rect


def area(shape: Shape) -> float:
    match shape:
        case Point():
            return 0.0
        case Circle(r):
            return 3.14159 * r * r
        case Rect(w, h):
            return w * h


shapes: list[Shape] = [Point(), Circle(1.0), Rect(2.0, 3.0)]
for shape in shapes:
    print(shape, area(shape))
print(shapes[2] == Rect(2.0, 3.0))
print(shapes[2] == Rect(3.0, 2.0))
