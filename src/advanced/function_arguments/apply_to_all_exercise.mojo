# src/advanced/function_arguments/apply_to_all_exercise.mojo
def apply_to_all(mut numbers: List[Int], f: Some[def(Int) -> Int]):
    for ref x in numbers:
        x = f(x)


def main():
    var prices: List[Int] = [10, 20, 30]
    var discount = 3
    apply_to_all(prices, lambda x: x - discount)
    print(prices)
