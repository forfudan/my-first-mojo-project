# src/basic/functions/sort_by_distance.mojo
def main():
    var numbers: List[Int] = [3, 14, 15, 9]
    var target = 10

    def closer(a: Int, b: Int) {imm target} -> Bool:
        return abs(a - target) < abs(b - target)

    sort(numbers, closer)
    print(numbers)
    sort(numbers, lambda (a, b): abs(a - target) > abs(b - target))
    print(numbers)
