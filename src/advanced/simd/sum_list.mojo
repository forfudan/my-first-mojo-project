# src/advanced/simd/sum_list.mojo
from std.benchmark import keep
from std.time import perf_counter_ns


def total_loop(numbers: List[Float64]) -> Float64:
    var result = 0.0
    for number in numbers:
        result += number
    return result


def total_simd(numbers: List[Float64]) -> Float64:
    var sums = SIMD[DType.float64, 4](0.0)
    var end = len(numbers) // 4 * 4
    for i in range(0, end, 4):
        sums += [numbers[i], numbers[i + 1], numbers[i + 2], numbers[i + 3]]
    var result = sums.reduce_add()
    for i in range(end, len(numbers)):  # The remaining numbers
        result += numbers[i]
    return result


def main():
    var numbers = [Float64(i % 10) for i in range(10_000_000)]

    var t0 = perf_counter_ns()
    var result = total_loop(numbers)
    keep(result)
    print("Loop:", result, "in", perf_counter_ns() - t0, "nanoseconds")

    t0 = perf_counter_ns()
    result = total_simd(numbers)
    keep(result)
    print("SIMD:", result, "in", perf_counter_ns() - t0, "nanoseconds")
