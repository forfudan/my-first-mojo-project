# src/apply/weiqi/save_exercise.mojo
from std.pathlib import Path

from game import Game, replay

comptime FILE = "weiqi.txt"


def main() raises:
    var moves: String = ""
    if Path(FILE).exists():
        moves = Path(FILE).read_text()
    var game = replay(9, moves)

    while game.passes < 2:
        print(game.board)
        var answer = input(String(t"{game.turn} to play: ")).strip().lower()
        try:
            if answer == "pass":
                game.pass_turn()
            else:
                _ = game.play(game.board.point(answer))
            moves += answer + "\n"
            with open(FILE, "w") as file:
                file.write(moves)
        except e:
            print(t"Not possible: {e}.")

    var black, white = game.board.score()
    print(t"Black has {black}, white has {white}.")
