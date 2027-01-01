# src/start/count_primes.py
from time import perf_counter


def count_primes(limit: int) -> int:
    count = 0
    for n in range(2, limit):
        is_prime = True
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
    limit = 300_000
    start = perf_counter()
    print(count_primes(limit), "primes below", limit)
    print(perf_counter() - start, "seconds")


main()
