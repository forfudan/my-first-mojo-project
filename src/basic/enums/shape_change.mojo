# src/basic/enums/shape_change.mojo
union Shape(Copyable, Writable):
    case point()
    case circle(Float64)
    case rect(Float64, Float64)

    def scale(mut self, factor: Float64):
        match self:
            case .point():
                pass
            case .circle(ref r):
                r *= factor
            case .rect(ref w, ref h):
                w *= factor
                h *= factor

    def has_no_corners(self) -> Bool:
        match self:
            case .point() | .circle(_):
                return True
            case _:
                return False


def main():
    var shape = Shape.rect(2.0, 3.0)
    shape.scale(2.0)
    print(shape, shape.has_no_corners())
    shape = .circle(0.5)
    print(shape, shape.has_no_corners())
