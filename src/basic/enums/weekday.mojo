# src/basic/enums/weekday.mojo
enum Weekday(Writable):
    case monday
    case tuesday
    case wednesday
    case thursday
    case friday
    case saturday
    case sunday

    def is_weekend(self) -> Bool:
        return self == .saturday or self == .sunday

    def next(self) -> Weekday:
        match self:
            case .monday: return .tuesday
            case .tuesday: return .wednesday
            case .wednesday: return .thursday
            case .thursday: return .friday
            case .friday: return .saturday
            case .saturday: return .sunday
            case .sunday: return .monday


def main():
    var today = Weekday.friday
    print(today, today.is_weekend())
    var tomorrow = today.next()
    print(tomorrow, tomorrow.is_weekend())
    var day: Weekday = .sunday
    print(day == Weekday.sunday, day == today)
