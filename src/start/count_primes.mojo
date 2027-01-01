# src/start/count_primes.mojo
from std.time import perf_counter


def count_primes(limit: Int) -> Int:
    var count = 0
    for n in range(2, limit):
        var is_prime = True
        for d in range(2, n):
            if d * d > n:
                break
            if n % d == 0:
                is_prime = False
                break
        if is_prime:
            count += 1
    return count


def main():
    var start = perf_counter()
    print(count_primes(300_000), "primes below 300000")
    print(perf_counter() - start, "seconds")
