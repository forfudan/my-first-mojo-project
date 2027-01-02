# src/apply/weiqi/game.mojo
"""A game of weiqi: the board, whose turn it is, and the rule of ko."""

from board import Board, Stone


struct Game(Copyable):
    """A game between black and white. Black plays first."""

    var board: Board
    var previous: Board  # the board before the last move
    var turn: Stone
    var passes: Int  # how many passes in a row

    def __init__(out self, size: Int = 9):
        self.board = Board(size)
        self.previous = Board(size)
        self.turn = .black
        self.passes = 0

    def play(mut self, point: Int) raises -> Int:
        """Plays a move and returns the number of captured stones."""
        var new_board = self.board.copy()
        var captured = new_board.place(point, self.turn)
        if new_board == self.previous:
            raise Error("ko: this would repeat the board before the last move")
        self.previous = self.board^
        self.board = new_board^
        self.turn = self.turn.opponent()
        self.passes = 0
        return captured

    def pass_turn(mut self):
        """Lets the other side play."""
        self.previous = self.board.copy()
        self.turn = self.turn.opponent()
        self.passes += 1


def replay(size: Int, moves: String) raises -> Game:
    """Plays moves such as "C4 D4 pass" on a new board."""
    var game = Game(size)
    for move in moves.split():
        if move == "pass":
            game.pass_turn()
        else:
            _ = game.play(game.board.point(String(move)))
    return game^
