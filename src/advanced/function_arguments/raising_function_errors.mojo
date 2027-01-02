# src/advanced/function_arguments/raising_function_errors.mojo
# This code will not compile
def apply(f: def(Int) thin -> Int, x: Int) -> Int:
    return f(x)


def half(x: Int) raises -> Int:
    if x % 2 != 0:
        raise Error("not an even number")
    return x // 2


def main() raises:
    print(apply(half, 8))
