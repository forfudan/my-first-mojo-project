# src/basic/functions/lambda_type_inference.mojo
def apply_twice(f: def(Int) thin -> Int, x: Int) -> Int:
    return f(f(x))


def main():
    print(apply_twice(lambda (x: Int) -> Int: x + 1, 40))  # Fully typed
    print(apply_twice(lambda (x: Int): x + 1, 40))  # Result type inferred
    print(apply_twice(lambda x: x + 1, 40))  # No types at all

    var numbers = [3, 1, 4, 2, 5]
    sort(numbers, lambda (a, b): a > b)
    print(numbers)
