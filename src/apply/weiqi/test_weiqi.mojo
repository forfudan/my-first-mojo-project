# src/apply/weiqi/test_weiqi.mojo
from std.testing import TestSuite, assert_equal, assert_raises

from board import Board, Stone
from game import Game, replay


def test_neighbors() raises:
    var board = Board(5)
    assert_equal(len(board.neighbors(board.point("A1"))), 2)
    assert_equal(len(board.neighbors(board.point("C1"))), 3)
    assert_equal(len(board.neighbors(board.point("C3"))), 4)


def test_shared_liberty_counts_once() raises:
    var game = replay(5, "B1 pass A2")
    var board = game.board.copy()
    _ = board.place(board.point("B2"), .black)
    assert_equal(board.liberties(board.group(board.point("B2"))), 5)


def test_capture_in_the_corner() raises:
    var game = replay(5, "A2 A1 B1")
    assert_equal(game.board.stones[game.board.point("A1")], .empty)


def test_capture_a_large_group() raises:
    var game = replay(5, "A2 A1 B2 B1 C2 C1 D2 D1 E1")
    for name in ["A1", "B1", "C1", "D1"]:
        assert_equal(game.board.stones[game.board.point(name)], .empty)


def test_no_liberties() raises:
    var game = replay(5, "B1 E5 A2")
    with assert_raises(contains="no liberties"):
        _ = game.play(game.board.point("A1"))
    # A move that is refused changes nothing
    assert_equal(game.board.stones[game.board.point("A1")], .empty)
    assert_equal(game.turn, .white)


def test_ko() raises:
    var game = replay(5, "C4 D4 B3 E3 C2 D2 D3 C3")
    with assert_raises(contains="ko"):
        _ = game.play(game.board.point("D3"))
    # After a move somewhere else, black may come back
    _ = game.play(game.board.point("A1"))
    game.pass_turn()
    assert_equal(game.play(game.board.point("D3")), 1)


def test_score() raises:
    var game = replay(5, "C1 D1 C2 D2 C3 D3 C4 D4 C5 D5")
    var black, white = game.board.score()
    assert_equal(black, 15)
    assert_equal(white, 10)


def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
