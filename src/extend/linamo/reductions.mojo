# src/extend/linamo/reductions.mojo
import linamo as la


def main() raises:
    var x = la.matrix[Float64]([[1.0, 2.0, 3.0], [5.0, 6.0, 10.0]])
    print(la.sum(x))  # All elements
    print(la.sum(x, axis=0))  # Combine the rows: one sum for each column
    print(la.mean(x, axis=1))  # Combine the columns: one mean for each row

    var big = x > 4.0  # A mask of booleans
    print(big)
    print(la.any(big), la.all(big))

    var mu = la.mean(x, axis=0)  # 1x3
    print(x - la.broadcast_to(mu, 2, 3))  # Subtract the mean of each column
