# src/basic/functions/with_zero.mojo
def with_zero(var numbers: List[Int]) -> List[Int]:
    numbers.append(0)
    return numbers^


def main():
    var a: List[Int] = [1, 2, 3]
    var b = with_zero(a.copy())  # Give a copy and keep `a`
    print(a, b)
    var c = with_zero(a^)  # Give `a` away
    print(c)
