# src/advanced/comptime/comptime_dynamic_value.mojo
# This code will not compile
def main() raises:
    var n = Int(input("Enter a number: "))
    comptime m = n * 2
    print(m)
