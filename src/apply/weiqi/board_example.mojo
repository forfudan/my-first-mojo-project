# src/apply/weiqi/board_example.mojo
from board import Board


def main() raises:
    var board = Board(9)
    board.stones[board.point("D4")] = .black
    board.stones[board.point("F6")] = .white
    print(board)
    print("D4 has the index", board.point("D4"))
