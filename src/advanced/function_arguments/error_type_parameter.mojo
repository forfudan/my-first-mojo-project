# src/advanced/function_arguments/error_type_parameter.mojo
struct OddNumber(Writable):
    var value: Int

    def __init__(out self, value: Int):
        self.value = value


def apply[
    E: AnyType, //
](f: Some[def(Int) raises E -> Int], x: Int) raises E -> Int:
    return f(x)


def half(x: Int) raises OddNumber -> Int:
    if x % 2 != 0:
        raise OddNumber(x)
    return x // 2


def double(x: Int) -> Int:
    return x * 2


def main():
    print(apply(double, 8))
    try:
        print(apply(half, 7))
    except OddNumber as e:
        print(e.value, "is an odd number")
