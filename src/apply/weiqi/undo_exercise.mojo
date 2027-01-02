# src/apply/weiqi/undo_exercise.mojo
from game import Game


def main() raises:
    var game = Game()
    var history: List[Game] = []

    while game.passes < 2:
        print(game.board)
        var answer = input(String(t"{game.turn} to play: ")).strip().lower()
        if answer == "undo":
            if len(history) > 0:
                game = history.pop()
            continue

        var before = game.copy()
        try:
            if answer == "pass":
                game.pass_turn()
            else:
                _ = game.play(game.board.point(answer))
            history.append(before^)
        except e:
            print(t"Not possible: {e}.")

    var black, white = game.board.score()
    print(t"Black has {black}, white has {white}.")
