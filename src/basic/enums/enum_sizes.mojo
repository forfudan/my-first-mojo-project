# src/basic/enums/enum_sizes.mojo
from std.sys import size_of


enum Weekday:
    case monday
    case tuesday
    case wednesday
    case thursday
    case friday
    case saturday
    case sunday


union Shape(Copyable):
    case point()
    case circle(Float64)
    case rect(Float64, Float64)


union Token(Copyable):
    case eof()
    case number(Int)
    case word(String)


def main():
    print("Weekday:                ", size_of[Weekday]())
    print("Shape:                  ", size_of[Shape]())
    print("Token:                  ", size_of[Token]())
    print("Int:                    ", size_of[Int]())
    print("Optional[Int]:          ", size_of[Optional[Int]]())
    print("Optional[Optional[Int]]:", size_of[Optional[Optional[Int]]]())
    print("Optional[Weekday]:      ", size_of[Optional[Weekday]]())
    print("String:                 ", size_of[String]())
    print("Optional[String]:       ", size_of[Optional[String]]())
    print("List[Int]:              ", size_of[List[Int]]())
    print("Optional[List[Int]]:    ", size_of[Optional[List[Int]]]())
