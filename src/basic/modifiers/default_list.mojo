# src/basic/modifiers/default_list.mojo
def add(x: Int, var items: List[Int] = []) -> List[Int]:
    items.append(x)
    return items^


def main():
    print(add(1))
    print(add(2))
