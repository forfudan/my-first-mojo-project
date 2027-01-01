# src/basic/functions/lambda_type_inference.py
def apply_twice(f, x: int) -> int:
    return f(f(x))


def main():
    print(apply_twice(lambda x: x + 1, 40))

    numbers = [3, 1, 4, 2, 5]
    numbers.sort(key=lambda x: -x)
    print(numbers)


main()
