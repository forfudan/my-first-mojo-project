# src/basic/modifiers/default_list.py
def add(x: int, items: list[int] = []) -> list[int]:
    items.append(x)
    return items


def main():
    print(add(1))
    print(add(2))


main()
