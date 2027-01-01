# src/basic/iteration/timer.py
from time import perf_counter


class Timer:
    def __init__(self):
        self.start = 0.0
        self.seconds = 0.0

    def __enter__(self):
        self.start = perf_counter()

    def __exit__(self, exc_type, exc, tb):
        self.seconds = perf_counter() - self.start


def main():
    timer = Timer()
    with timer:
        total = 0
        for i in range(1_000_000):
            total += i * i % 7
        print("The result is", total)
    print("It took", timer.seconds, "seconds")


main()
