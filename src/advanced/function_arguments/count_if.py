# src/advanced/function_arguments/count_if.py
def count_if(numbers: list[int], f) -> int:
    count = 0
    for x in numbers:
        if f(x):
            count += 1
    return count


def main():
    numbers = [3, 14, 15, 9]
    limit = 10

    def is_big(x: int) -> bool:
        return x > limit

    print(count_if(numbers, is_big))
    print(count_if(numbers, lambda x: x > limit))


main()
