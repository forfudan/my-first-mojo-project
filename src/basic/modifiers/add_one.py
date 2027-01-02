# src/basic/modifiers/add_one.py
def add_one(numbers: list[int]):
    for i in range(len(numbers)):
        numbers[i] += 1


def main():
    a = [1, 2, 3]
    add_one(a)
    print(a)


main()
