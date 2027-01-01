# src/extend/decimo/fibonacci_bigint.mojo
from decimo import BigInt


def fibonacci(n: Int) -> BigInt:
    """Returns the n-th Fibonacci number, starting from F(0) = 0."""
    var prev = BigInt(0)
    var curr = BigInt(1)
    for _ in range(n):
        prev, curr = curr.copy(), prev + curr
    return prev^


def main():
    for n in [93, 94, 100]:
        print("F(" + String(n) + ") =", fibonacci(n))
