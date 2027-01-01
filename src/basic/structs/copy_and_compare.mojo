# src/basic/structs/copy_and_compare.mojo
@fieldwise_init
struct Point(Copyable, Equatable, Writable):
    var x: Int
    var y: Int


def main():
    var a = Point(1, 2)
    var b = a.copy()
    print(a == b)
    b.x = 10
    print(a, b)
    print(a == b)
