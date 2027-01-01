# src/basic/enums/enum_has_no_value.mojo
# This code will not compile
enum Weekday(Writable):
    case monday
    case tuesday


def main():
    var day = Weekday.monday
    print(Int(day))
    print(day < Weekday.tuesday)
