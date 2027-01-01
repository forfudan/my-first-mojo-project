# src/basic/collections/set_basics.mojo
from std.collections import Set


def main():
    var fruits: Set[String] = {"apple", "banana"}
    fruits.add("cherry")
    fruits.add("apple")  # It is already there, so nothing changes
    fruits.discard("banana")
    print(fruits, len(fruits), "apple" in fruits)

    var a: Set[Int] = {1, 2, 3}
    var b: Set[Int] = {3, 4}
    print(a | b)  # In `a` or in `b`
    print(a & b)  # In both
    print(a - b)  # In `a`, but not in `b`
