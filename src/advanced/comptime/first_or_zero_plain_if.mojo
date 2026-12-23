# src/advanced/comptime/first_or_zero_plain_if.mojo
# This code will not compile
def first_or_zero[n: Int]() -> Int:
    if n > 0:
        var arr = Array[Int, n](fill=7)
        return arr[0]
    else:
        return 0


def main():
    print(first_or_zero[3]())
    print(first_or_zero[0]())
