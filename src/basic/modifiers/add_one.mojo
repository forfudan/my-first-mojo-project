# src/basic/modifiers/add_one.mojo
def add_one(mut numbers: List[Int]):
    for i in range(len(numbers)):
        numbers[i] += 1


def main():
    var a: List[Int] = [1, 2, 3]
    add_one(a)
    print(a)
