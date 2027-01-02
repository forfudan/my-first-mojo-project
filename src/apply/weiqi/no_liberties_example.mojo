# src/apply/weiqi/no_liberties_example.mojo
from board import Board


def main() raises:
    var board = Board(5)
    board.stones[board.point("A2")] = .black
    board.stones[board.point("B1")] = .black
    try:
        _ = board.place(board.point("A1"), .white)
    except e:
        print(e)
    print(board)
