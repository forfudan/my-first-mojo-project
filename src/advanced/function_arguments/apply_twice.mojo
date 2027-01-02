# src/advanced/function_arguments/apply_twice.mojo
def apply_twice(f: def(Int) thin -> Int, x: Int) -> Int:
    return f(f(x))


def double(x: Int) -> Int:
    return x * 2


def main():
    print(apply_twice(double, 3))
    print(apply_twice(lambda x: x + 1, 40))
