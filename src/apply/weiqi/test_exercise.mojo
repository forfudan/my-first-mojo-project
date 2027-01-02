# src/apply/weiqi/test_exercise.mojo
from std.testing import TestSuite, assert_equal

from game import replay


def test_capture_two_groups() raises:
    var game = replay(5, "A3 A2 B2 B1 C1 pass")
    assert_equal(game.play(game.board.point("A1")), 2)


def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
