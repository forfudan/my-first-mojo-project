# src/basic/iteration/timer.mojo
from std.time import perf_counter


struct Timer:
    var start: Float64
    var seconds: Float64

    def __init__(out self):
        self.start = 0.0
        self.seconds = 0.0

    def __enter__(mut self):
        self.start = perf_counter()

    def __exit__(mut self):
        self.seconds = perf_counter() - self.start


def main():
    var timer = Timer()
    with timer:
        var total = 0
        for i in range(1_000_000):
            total += i * i % 7
        print("The result is", total)
    print("It took", timer.seconds, "seconds")
