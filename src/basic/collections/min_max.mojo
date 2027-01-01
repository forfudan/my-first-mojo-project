# src/basic/collections/min_max.mojo
def min_max(numbers: List[Int]) -> Tuple[Int, Int]:
    var low = numbers[0]
    var high = numbers[0]
    for number in numbers:
        low = min(low, number)
        high = max(high, number)
    return low, high


def main():
    var low, high = min_max([3, 1, 4, 1, 5])
    print("From", low, "to", high)
