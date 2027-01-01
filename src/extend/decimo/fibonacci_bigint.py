# src/extend/decimo/fibonacci_bigint.py
def fibonacci(n: int) -> int:
    """Returns the n-th Fibonacci number, starting from F(0) = 0."""
    prev = 0
    curr = 1
    for _ in range(n):
        prev, curr = curr, prev + curr
    return prev


def main():
    for n in [93, 94, 100]:
        print("F(" + str(n) + ") =", fibonacci(n))


main()
