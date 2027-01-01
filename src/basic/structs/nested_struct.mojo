# src/basic/structs/nested_struct.mojo
from std.reflection import reflect
from std.sys import size_of


@fieldwise_init
struct Date(Copyable):
    var year: UInt16
    var month: UInt8
    var day: UInt8


struct Student:
    var birthday: Date
    var scores: List[Int]

    def __init__(out self, birthday: Date, var scores: List[Int]):
        self.birthday = birthday.copy()
        self.scores = scores^


def main():
    var student = Student(Date(2008, 5, 1), [90, 85, 77])
    print("Date:", size_of[Date](), "bytes")
    print("Student:", size_of[Student](), "bytes")
    print("    birthday at", reflect[Student].field_offset[name="birthday"]())
    print("    scores at", reflect[Student].field_offset[name="scores"]())
    print("student.birthday.year =", student.birthday.year)
    print("student.scores =", student.scores)
