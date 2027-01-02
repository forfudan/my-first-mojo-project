# src/apply/weiqi/ko_example.mojo
from game import replay


def main() raises:
    var game = replay(5, "C4 D4 B3 E3 C2 D2 D3")
    print(game.board)
    print("captured:", game.play(game.board.point("C3")))
    print(game.board)
    try:
        _ = game.play(game.board.point("D3"))
    except e:
        print(e)
