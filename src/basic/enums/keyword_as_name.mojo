# src/basic/enums/keyword_as_name.mojo
# This code will not compile
from std.collections import Set


def main():
    var a: Set[Int] = {1, 2}
    var b: Set[Int] = {2, 3}
    var union = a.union(b)
    print(len(union))
