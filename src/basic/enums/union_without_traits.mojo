# src/basic/enums/union_without_traits.mojo
# This code will not compile
union Token:
    case number(Int)
    case word(String)


def main():
    var a = Token.number(1)
    var b = a
    print(b)
