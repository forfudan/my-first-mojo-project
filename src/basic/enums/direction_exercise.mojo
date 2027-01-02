# src/basic/enums/direction_exercise.mojo
enum Direction(Writable):
    case up
    case down
    case left
    case right

    def opposite(self) -> Direction:
        match self:
            case .up: return .down
            case .down: return .up
            case .left: return .right
            case .right: return .left


def turn(current: Direction, wanted: Direction) -> Direction:
    if wanted == current.opposite():
        return current
    return wanted


def main():
    print(turn(.up, .left))
    print(turn(.up, .down))
