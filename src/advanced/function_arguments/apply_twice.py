# src/advanced/function_arguments/apply_twice.py
def apply_twice(f, x: int) -> int:
    return f(f(x))


def double(x: int) -> int:
    return x * 2


def main():
    print(apply_twice(double, 3))
    print(apply_twice(lambda x: x + 1, 40))


main()
