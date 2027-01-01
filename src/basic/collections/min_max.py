# src/basic/collections/min_max.py
def min_max(numbers: list[int]) -> tuple[int, int]:
    low = numbers[0]
    high = numbers[0]
    for number in numbers:
        low = min(low, number)
        high = max(high, number)
    return low, high


def main():
    low, high = min_max([3, 1, 4, 1, 5])
    print("From", low, "to", high)


main()
