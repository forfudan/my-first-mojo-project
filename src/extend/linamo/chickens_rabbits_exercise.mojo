# src/extend/linamo/chickens_rabbits_exercise.mojo
import linamo as la


def main() raises:
    # chickens + rabbits = 35 heads, 2 * chickens + 4 * rabbits = 94 feet
    var a = la.matrix[Float64]([[1, 1], [2, 4]])
    var b = la.matrix[Float64]([[35], [94]])
    var x = la.solve(a, b)
    print("Chickens:", x[0, 0])
    print("Rabbits:", x[1, 0])
