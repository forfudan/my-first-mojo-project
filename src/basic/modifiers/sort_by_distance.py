# src/basic/modifiers/sort_by_distance.py
def main():
    numbers = [3, 14, 15, 9]
    target = 10

    def distance(x: int) -> int:
        return abs(x - target)

    numbers.sort(key=distance)
    print(numbers)
    numbers.sort(key=lambda x: -abs(x - target))
    print(numbers)


main()
