# src/advanced/comptime/comptime_for_values.mojo
from std.sys import simd_width_of


def main():
    comptime for width in [1, 2, 4, 8]:
        var v = SIMD[DType.int32, width](1)
        print("Width", width, "-> sum:", v.reduce_add())

    comptime for dtype in [DType.uint8, DType.float32, DType.float64]:
        print(dtype, "fits", simd_width_of[dtype](), "elements in one register")
