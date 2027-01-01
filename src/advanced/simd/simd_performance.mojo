# src/advanced/simd/simd_performance.mojo
from std.benchmark import keep
from std.time import perf_counter_ns


def main():
    var number_of_iterations = 10_000_000

    # Use a loop over the elements of two lists
    var list_a: List[Float64] = [1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0]
    var list_sum: List[Float64] = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
    var t0 = perf_counter_ns()
    for _ in range(number_of_iterations):
        for i in range(8):
            list_sum[i] += list_a[i]
    keep(list_sum[0])
    var time_list = perf_counter_ns() - t0
    print("Use a loop over two lists:")
    print("Result is", list_sum, "in", time_list, "nanoseconds.")

    print()

    # Use one operation on two SIMDs
    var simd_a = SIMD[DType.float64, 8](1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0)
    var simd_sum = SIMD[DType.float64, 8](0.0)
    t0 = perf_counter_ns()
    for _ in range(number_of_iterations):
        simd_sum += simd_a
    keep(simd_sum)
    var time_simd = perf_counter_ns() - t0
    print("Use one operation on two SIMDs:")
    print("Result is", simd_sum, "in", time_simd, "nanoseconds.")

    print()
    print("Speedup:", Float64(time_list) / Float64(time_simd))
