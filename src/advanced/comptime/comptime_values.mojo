# src/advanced/comptime/comptime_values.mojo
comptime SIZE = 4
comptime Vec4 = SIMD[DType.float32, 4]


def fib(n: Int) -> Int:
    if n < 2:
        return n
    return fib(n - 1) + fib(n - 2)


comptime FIB20 = fib(20)


struct Length:
    comptime unit = "cm"
    var value: Float64

    def __init__(out self, value: Float64):
        self.value = value

    def show(self):
        print(self.value, Self.unit)


struct Grid[rows: Int, cols: Int]:
    comptime size = Self.rows * Self.cols


def main():
    var v = Vec4(1.5)
    print("SIZE =", SIZE)
    print("v =", v)
    print("FIB20 =", FIB20)
    Length(3.5).show()
    print("Unit of Length:", Length.unit)
    print("Size of Grid[3, 4]:", Grid[3, 4].size)
