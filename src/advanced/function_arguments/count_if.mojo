# src/advanced/function_arguments/count_if.mojo
def count_if(numbers: List[Int], f: Some[def(Int) -> Bool]) -> Int:
    var count = 0
    for x in numbers:
        if f(x):
            count += 1
    return count


def main():
    var numbers: List[Int] = [3, 14, 15, 9]
    var limit = 10

    def is_big(x: Int) {imm limit} -> Bool:
        return x > limit

    print(count_if(numbers, is_big))
    print(count_if(numbers, lambda x: x > limit))
