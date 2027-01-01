# src/advanced/unsafe/aliasing.mojo
def add_twice(mut x: Int, mut y: Int):
    x += y
    x += y


def main():
    var a = 1
    var b = 1
    add_twice(a, b)
    print("Two variables:", a)

    var c = 1
    var p = Pointer(to=c).unsafe_origin_cast[MutUnsafeUntrackedOrigin]()
    var q = p
    add_twice(p[], q[])
    print("One variable: ", c)
