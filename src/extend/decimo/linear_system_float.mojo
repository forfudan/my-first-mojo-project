# src/extend/decimo/linear_system_float.mojo
def main():
    # 3x + 2y + z = 39, 2x + 3y + z = 34, x + 2y + 3z = 26
    # Each row holds the coefficients and the right-hand side
    var m: List[List[Float64]] = [
        [3.0, 2.0, 1.0, 39.0],
        [2.0, 3.0, 1.0, 34.0],
        [1.0, 2.0, 3.0, 26.0],
    ]
    var n = len(m)

    # Elimination: make zeros below the diagonal
    for col in range(n):
        for row in range(col + 1, n):
            var factor = m[row][col] / m[col][col]
            for k in range(col, n + 1):
                m[row][k] -= factor * m[col][k]

    # Back substitution: solve from the last row upwards
    var x: List[Float64] = [0.0, 0.0, 0.0]
    for row in range(n - 1, -1, -1):
        var total = m[row][n]
        for k in range(row + 1, n):
            total -= m[row][k] * x[k]
        x[row] = total / m[row][row]

    print(x[0], x[1], x[2])
