# src/advanced/function_arguments/wrap_in_lambda.mojo
struct OddNumber(Writable):
    var value: Int

    def __init__(out self, value: Int):
        self.value = value


def apply(f: Some[def(Int) raises -> Int], x: Int) raises -> Int:
    return f(x)


def half(x: Int) raises OddNumber -> Int:
    if x % 2 != 0:
        raise OddNumber(x)
    return x // 2


def main() raises:
    print(apply(lambda (x: Int) raises -> Int: half(x), 8))
