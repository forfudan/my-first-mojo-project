# src/advanced/generic/largest_exercise.mojo
def largest[T: Comparable & Copyable](items: List[T]) raises -> T:
    if len(items) == 0:
        raise Error("The list is empty")
    var best = 0
    for i in range(1, len(items)):
        if items[i] > items[best]:
            best = i
    return items[best].copy()


def main() raises:
    print(largest([3, 9, 4]))
    print(largest([2.5, 0.5]))
    var fruits: List[String] = ["pear", "plum", "apple"]
    print(largest(fruits))
