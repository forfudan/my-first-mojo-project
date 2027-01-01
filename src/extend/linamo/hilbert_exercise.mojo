# src/extend/linamo/hilbert_exercise.mojo
import linamo as la


def main() raises:
    comptime n = 4
    var f = la.zeros[Float64](n, n)
    var r = la.zeros[la.Rational](n, n)
    for i in range(n):
        for j in range(n):
            f[i, j] = 1.0 / Float64(i + j + 1)
            r[i, j] = la.Rational(1, i + j + 1)
    print("Float64: ", la.inv(f)[n - 1, n - 1])
    print("Rational:", la.inv(r)[n - 1, n - 1])
