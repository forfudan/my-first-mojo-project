# src/advanced/function_arguments/repeat_exercise.mojo
def repeat(f: Some[def(Int) raises -> Int], x: Int, times: Int) raises -> Int:
    var result = x
    for _ in range(times):
        result = f(result)
    return result


def half(x: Int) raises -> Int:
    if x % 2 != 0:
        raise Error("not an even number")
    return x // 2


def main() raises:
    var step = 5
    print(repeat(lambda x: x * 2, 1, 10))
    print(repeat(lambda x: x + step, 0, 3))
    print(repeat(half, 40, 3))
