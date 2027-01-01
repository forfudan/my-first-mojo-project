# src/basic/functions/add_total_exercise.mojo
def add_total(mut numbers: List[Int]):
    var total = 0
    for x in numbers:
        total += x
    numbers.append(total)


def main():
    var a: List[Int] = [1, 2, 3]
    add_total(a)
    print(a)
