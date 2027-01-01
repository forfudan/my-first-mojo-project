# src/basic/structs/static_method.mojo
@fieldwise_init
struct Circle(Writable):
    comptime PI = 3.14159

    var radius: Float64

    @staticmethod
    def unit() -> Self:
        return Self(1.0)

    def area(self) -> Float64:
        return Self.PI * self.radius**2


def main():
    var circle = Circle.unit()
    print(circle, circle.area())
    print(Circle.PI)
