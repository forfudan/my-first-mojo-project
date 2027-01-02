# src/basic/modifiers/reset.mojo
def reset(mut numbers: List[Int]):
    numbers = [0]


def main():
    var a: List[Int] = [1, 2, 3]
    reset(a)
    print(a)
