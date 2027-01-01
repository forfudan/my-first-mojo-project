# src/basic/enums/weekday_from_number.mojo
enum Weekday(Writable):
    case monday
    case tuesday
    case wednesday
    case thursday
    case friday
    case saturday
    case sunday

    def __init__(out self, number: Int) raises:
        match number:
            case 1: self = .monday
            case 2: self = .tuesday
            case 3: self = .wednesday
            case 4: self = .thursday
            case 5: self = .friday
            case 6: self = .saturday
            case 7: self = .sunday
            case _: raise Error("There is no weekday number ", number)

    def number(self) -> Int:
        match self:
            case .monday: return 1
            case .tuesday: return 2
            case .wednesday: return 3
            case .thursday: return 4
            case .friday: return 5
            case .saturday: return 6
            case .sunday: return 7


def main() raises:
    print(Weekday.friday.number())
    print(Weekday(5))
    match Weekday(6):
        case .saturday | .sunday:
            print("Weekend!")
        case _:
            print("Back to work.")
    try:
        print(Weekday(8))
    except e:
        print(e)
