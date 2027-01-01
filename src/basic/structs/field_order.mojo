# src/basic/structs/field_order.mojo
from std.reflection import reflect
from std.sys import size_of


struct Loose:
    var a: UInt8
    var b: Int64
    var c: UInt8


struct Tight:
    var b: Int64
    var a: UInt8
    var c: UInt8


def main():
    print("Loose:", size_of[Loose](), "bytes")
    print("    a at", reflect[Loose].field_offset[name="a"]())
    print("    b at", reflect[Loose].field_offset[name="b"]())
    print("    c at", reflect[Loose].field_offset[name="c"]())
    print("Tight:", size_of[Tight](), "bytes")
    print("    b at", reflect[Tight].field_offset[name="b"]())
    print("    a at", reflect[Tight].field_offset[name="a"]())
    print("    c at", reflect[Tight].field_offset[name="c"]())
