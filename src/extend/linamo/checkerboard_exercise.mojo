# src/extend/linamo/checkerboard_exercise.mojo
import linamo as la


def main() raises:
    var board = la.zeros[Float64](5, 5)
    # Even rows and even columns, then odd rows and odd columns
    board.view_mut(slice(0, 5, 2), slice(0, 5, 2)).set(1.0)
    board.view_mut(slice(1, 5, 2), slice(1, 5, 2)).set(1.0)
    print(board)
    print("Number of ones:", la.sum(board))
