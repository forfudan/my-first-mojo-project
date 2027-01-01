# src/basic/enums/shape.mojo
union Shape(Copyable, Equatable, Writable):
    case point()
    case circle(Float64)
    case rect(Float64, Float64)

    def area(self) -> Float64:
        match self:
            case .point():
                return 0.0
            case .circle(r):
                return 3.14159 * r * r
            case .rect(w, h):
                return w * h


def main():
    var shapes: List[Shape] = [.point(), .circle(1.0), .rect(2.0, 3.0)]
    for shape in shapes:
        print(shape, shape.area())
    print(shapes[2] == Shape.rect(2.0, 3.0))
    print(shapes[2] == Shape.rect(3.0, 2.0))
