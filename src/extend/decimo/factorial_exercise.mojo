# src/extend/decimo/factorial_exercise.mojo
from decimo import BigInt


def factorial(n: Int) -> BigInt:
    """Returns n! = 1 * 2 * ... * n."""
    var result = BigInt(1)
    for i in range(2, n + 1):
        result *= i
    return result^


def main():
    var f = factorial(100)
    print(f)
    print("100! has", f.number_of_digits(), "digits")
