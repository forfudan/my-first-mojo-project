# src/basic/structs/complex_number_writable.mojo
struct Complex(Writable):
    var real: Float64
    var imag: Float64

    def __init__(out self, real: Float64 = 0.0, imag: Float64 = 0.0):
        self.real = real
        self.imag = imag


def main():
    var c1 = Complex(3.0, 4.0)
    print("Complex number c1:", c1)
