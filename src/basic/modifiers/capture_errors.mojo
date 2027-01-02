# src/basic/modifiers/capture_errors.mojo
# This code will not compile
def main():
    var numbers: List[Int] = [3, 14, 15, 9]
    var target = 10

    def closer(a: Int, b: Int) -> Bool:
        return abs(a - target) < abs(b - target)

    sort(numbers, closer)
    print(numbers)
