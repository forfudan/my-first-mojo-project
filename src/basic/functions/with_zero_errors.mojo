# src/basic/functions/with_zero_errors.mojo
# This code will not compile
def with_zero(var numbers: List[Int]) -> List[Int]:
    numbers.append(0)
    return numbers^


def main():
    var a: List[Int] = [1, 2, 3]
    var b = with_zero(a)
    print(a, b)
