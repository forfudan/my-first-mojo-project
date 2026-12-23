# src/advanced/generic/default_implementation_of_builtin_traits.mojo
struct Pixel(Copyable, Equatable, Writable):
    var x: Int
    var y: Int

    def __init__(out self, x: Int, y: Int):
        self.x = x
        self.y = y


def main():
    var point1 = Pixel(212, 149)
    var point2 = point1.copy()
    print(point1)
    print(point1 == point2)
    print(point1 != Pixel(-12, 391))
