# src/basic/errors/unhandled_error_types.mojo
from std.io import IOError


def main():
    try:
        var f = open("divisor.txt", "r")
        var y = Int(f.read())
        f^.close()
        print("The number is", y)
    except IOError as e:
        print("Cannot read the file:", e)
