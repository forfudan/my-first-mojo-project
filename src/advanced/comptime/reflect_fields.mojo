# src/advanced/comptime/reflect_fields.mojo
from std.reflection import reflect


struct Book:
    var title: String
    var pages: Int
    var price: Float64


def main():
    comptime info = reflect[Book]
    print("Type name:", info.base_name())
    print("Number of fields:", info.field_count())
    comptime for i in range(info.field_count()):
        comptime name = info.field_names()[i]
        print("  ", name, ":", info.field_at[i].name())
