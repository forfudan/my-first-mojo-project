# src/advanced/comptime/describe_number.mojo
def describe[n: Int]():
    comptime if n == 0:
        print("zero")
    elif n < 0:
        print("negative")
    else:
        print("positive")
        var total = 0
        for i in range(n):
            total += i
        print("Sum of the numbers below it:", total)


def main():
    describe[0]()
    describe[-2]()
    describe[4]()
