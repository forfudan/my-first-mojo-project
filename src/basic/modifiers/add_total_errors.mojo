# src/basic/modifiers/add_total_errors.mojo
# This code will not compile
def add_total(numbers: List[Int]):
    var total = 0
    for x in numbers:
        total += x
    numbers.append(total)


def main():
    var a: List[Int] = [1, 2, 3]
    add_total(a)
    print(a)
