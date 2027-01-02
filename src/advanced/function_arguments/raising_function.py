# src/advanced/function_arguments/raising_function.py
def apply(f, x: int) -> int:
    return f(x)


def half(x: int) -> int:
    if x % 2 != 0:
        raise ValueError("not an even number")
    return x // 2


def double(x: int) -> int:
    return x * 2


def main():
    print(apply(half, 8))
    print(apply(double, 8))
    try:
        print(apply(half, 7))
    except ValueError as e:
        print("Something went wrong:", e)


main()
