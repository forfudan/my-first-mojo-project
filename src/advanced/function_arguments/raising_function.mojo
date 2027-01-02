# src/advanced/function_arguments/raising_function.mojo
def apply(f: Some[def(Int) raises -> Int], x: Int) raises -> Int:
    return f(x)


def half(x: Int) raises -> Int:
    if x % 2 != 0:
        raise Error("not an even number")
    return x // 2


def double(x: Int) -> Int:
    return x * 2


def main() raises:
    print(apply(half, 8))
    print(apply(double, 8))
    try:
        print(apply(half, 7))
    except as e:
        print("Something went wrong:", e)
