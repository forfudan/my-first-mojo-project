# src/basic/matching/calculator_exercise.mojo
def calculate(text: String) raises -> Float64:
    match text.split():
        case [a, "+", b]:
            return Float64(a) + Float64(b)
        case [a, "-", b]:
            return Float64(a) - Float64(b)
        case [a, "*", b]:
            return Float64(a) * Float64(b)
        case [a, "/", b]:
            return Float64(a) / Float64(b)
        case _:
            raise Error("I do not understand: " + text)


def main():
    for text in ["3 + 4", "10 - 2.5", "6 * 7", "8 / 0", "3 +"]:
        try:
            print(text, "=", calculate(text))
        except e:
            print(e)
