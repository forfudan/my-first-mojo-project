# src/basic/enums/non_exhaustive_enum.mojo
# This code will not compile
enum Level(Writable):
    case low
    case medium
    case high


def describe(level: Level) -> String:
    match level:
        case .low:
            return "Take it easy."
        case .medium:
            return "Pay attention."


def main():
    print(describe(Level.high))
