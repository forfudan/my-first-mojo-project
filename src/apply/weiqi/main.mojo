# src/apply/weiqi/main.mojo
from game import Game


def main() raises:
    var game = Game()
    var message: String = "Enter a point, e.g., D4, or `pass`."

    while game.passes < 2:
        print("\x1b[2J\x1b[H", end="")  # clear the screen
        print(game.board)
        print(message)
        var name = "Black" if game.turn == .black else "White"
        var prompt = String(t"{name} ({game.turn}) to play: ")
        var answer = input(prompt).strip().lower()

        if answer == "pass":
            game.pass_turn()
            message = String(t"{name} passes.")
            continue
        try:
            var captured = game.play(game.board.point(answer))
            message = String(t"{name} plays {answer.upper()}.")
            if captured > 0:
                message += String(t" Captured stones: {captured}.")
        except e:
            message = String(t"Not possible: {e}.")

    var black, white = game.board.score()
    print(t"Black has {black}, white has {white}.")
