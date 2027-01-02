# src/advanced/generic/generic_union_without_deinitable.mojo
# This code will not compile
union Parsed[T: Copyable](Copyable):
    case ok(Self.T)
    case error(String)


def main():
    var result = Parsed[Int].ok(42)
