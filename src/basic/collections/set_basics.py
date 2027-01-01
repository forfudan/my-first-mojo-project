# src/basic/collections/set_basics.py
def main():
    fruits: set[str] = {"apple", "banana"}
    fruits.add("cherry")
    fruits.add("apple")  # It is already there, so nothing changes
    fruits.discard("banana")
    print(sorted(fruits), len(fruits), "apple" in fruits)

    a: set[int] = {1, 2, 3}
    b: set[int] = {3, 4}
    print(a | b)  # In `a` or in `b`
    print(a & b)  # In both
    print(a - b)  # In `a`, but not in `b`


main()
