# src/basic/errors/unreachable_except_clause.mojo
from std.io import IOError


def main():
    try:
        var f = open("divisor.txt", "r")
        var y = Int(f.read())
        f^.close()
        print("The number is", y)
    except as e:
        print("Something went wrong:", e)
    except IOError:
        print("Cannot read the file")
