# src/basic/matching/classify_point.mojo
def classify(point: Tuple[Int, Int]) -> String:
    match point:
        case (0, 0):
            return "at the origin"
        case (x, y) if x == y:
            return "on the diagonal"
        case (0, _) | (_, 0):
            return "on an axis"
        case (x, y) if x + y == 0:
            return "on the anti-diagonal"
        case _:
            return "somewhere else"


def classify_with_if(point: Tuple[Int, Int]) -> String:
    match point:
        case (x, y):
            if x == 0 and y == 0:
                return "at the origin"
            elif x == y:
                return "on the diagonal"
            elif x == 0 or y == 0:
                return "on an axis"
            elif x + y == 0:
                return "on the anti-diagonal"
            else:
                return "somewhere else"


def main():
    for point in [(0, 0), (2, 2), (0, 5), (3, -3), (1, 2)]:
        print(point, classify(point), "|", classify_with_if(point))
