# src/apply/weiqi/capture_example.mojo
from board import Board


def main() raises:
    var board = Board(5)
    for name in ["B3", "C4", "D4", "E3", "C2"]:
        board.stones[board.point(name)] = .black
    for name in ["C3", "D3"]:
        board.stones[board.point(name)] = .white
    print(board)

    var group = board.group(board.point("C3"))
    print("stones:", len(group), "liberties:", board.liberties(group))
    print("captured:", board.place(board.point("D2"), .black))
    print(board)
