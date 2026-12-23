# src/advanced/comptime/size_class.mojo
def size_class[n: Int]() -> String:
    comptime match n:
        case 0:
            return "empty"
        case 1 | 2 | 3:
            return "small"
        case _ if n < 100:
            return "medium"
        case _:
            return "large"


def kind[dtype: DType]() -> String:
    comptime match dtype:
        case DType.float32 | DType.float64:
            return "floating-point"
        case DType.bool:
            return "boolean"
        case _:
            return "other"


def main():
    print(size_class[0](), size_class[2](), size_class[42](), size_class[500]())
    print(kind[DType.float32](), kind[DType.bool](), kind[DType.int8]())
