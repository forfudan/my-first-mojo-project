# src/basic/functions/captures.py
def main():
    k = 1
    calls = 0

    def now(x: int) -> int:
        nonlocal calls
        calls += 1
        return x + k

    def then(x: int, k: int = k) -> int:
        return x + k

    k = 100
    print(now(5))
    print(then(5))
    print(now(6))
    print("calls:", calls)


main()
