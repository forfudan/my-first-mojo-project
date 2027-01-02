# src/basic/enums/triangle_exercise.mojo
union Shape(Copyable, Writable):
    case point()
    case circle(Float64)
    case rect(Float64, Float64)
    case triangle(Float64, Float64)  # base and height

    def area(self) -> Float64:
        match self:
            case .point():
                return 0.0
            case .circle(r):
                return 3.14159 * r * r
            case .rect(w, h):
                return w * h
            case .triangle(base, height):
                return base * height / 2

    def scale(mut self, factor: Float64):
        match self:
            case .point():
                pass
            case .circle(ref r):
                r *= factor
            case .rect(ref w, ref h):
                w *= factor
                h *= factor
            case .triangle(ref base, ref height):
                base *= factor
                height *= factor

    def has_no_corners(self) -> Bool:
        match self:
            case .point() | .circle(_):
                return True
            case _:
                return False


def main():
    var shape = Shape.triangle(4.0, 3.0)
    shape.scale(2.0)
    print(shape, shape.area(), shape.has_no_corners())
