# src/basic/structs/fieldwise_init.mojo
@fieldwise_init
struct Point(Writable):
    var x: Int
    var y: Int


def main():
    print(Point(1, 2))
    print(Point(x=3, y=4))
