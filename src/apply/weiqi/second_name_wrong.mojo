# src/apply/weiqi/second_name_wrong.mojo
# This code will not compile
from board import Board


def main() raises:
    var board = Board(5)
    var previous = board
    _ = board.place(12, .black)
    print(board == previous)
