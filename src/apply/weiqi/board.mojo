# src/apply/weiqi/board.mojo
"""The stones and the board of a game of weiqi."""

from std.collections import Set

comptime LETTERS = "ABCDEFGHJ"
"""The names of the columns. As on a real board, there is no I."""


enum Stone(Writable):
    """What is on a point of the board."""

    case empty
    case black
    case white

    def opponent(self) -> Self:
        """Returns the stone of the other side."""
        match self:
            case .black:
                return .white
            case .white:
                return .black
            case .empty:
                return .empty

    def write_to(self, mut writer: Some[Writer]):
        match self:
            case .black:
                writer.write("●")
            case .white:
                writer.write("○")
            case .empty:
                writer.write("·")


struct Board(Copyable, Equatable, Writable):
    """A square board with at most 9 rows and 9 columns."""

    var size: Int
    var stones: List[Stone]  # row after row, from the top

    def __init__(out self, size: Int):
        self.size = size
        self.stones = [Stone.empty for _ in range(size * size)]

    def write_to(self, mut writer: Some[Writer]):
        for row in range(self.size):
            writer.write(self.size - row)
            for column in range(self.size):
                writer.write(" ", self.stones[row * self.size + column])
            writer.write("\n")
        writer.write(" ")
        for column in range(self.size):
            writer.write(" ", LETTERS[byte=column])

    def point(self, name: String) raises -> Int:
        """Returns the index of a point, e.g., 48 for D4 on a 9x9 board."""
        for row in range(self.size):
            for column in range(self.size):
                if name.upper() == String(
                    t"{LETTERS[byte=column]}{self.size - row}"
                ):
                    return row * self.size + column
        raise Error(t"there is no point {name} on the board")

    def neighbors(self, point: Int) -> List[Int]:
        """Returns the points next to a point: above, below, left, right."""
        var row = point // self.size
        var column = point % self.size
        var result: List[Int] = []
        if row > 0:
            result.append(point - self.size)
        if row < self.size - 1:
            result.append(point + self.size)
        if column > 0:
            result.append(point - 1)
        if column < self.size - 1:
            result.append(point + 1)
        return result^

    def group(self, start: Int) -> List[Int]:
        """Returns all points that are connected to `start` and look the same.
        """
        var result: List[Int] = [start]
        var i = 0
        while i < len(result):
            for neighbor in self.neighbors(result[i]):
                if (
                    self.stones[neighbor] == self.stones[start]
                    and neighbor not in result
                ):
                    result.append(neighbor)
            i += 1
        return result^

    def liberties(self, group: List[Int]) -> Int:
        """Returns the number of empty points next to a group."""
        var found = Set[Int]()
        for point in group:
            for neighbor in self.neighbors(point):
                if self.stones[neighbor] == .empty:
                    found.add(neighbor)
        return len(found)

    def place(mut self, point: Int, stone: Stone) raises -> Int:
        """Places a stone and returns the number of captured stones.

        If it raises an error, the stone may still be on the board.
        """
        if self.stones[point] != .empty:
            raise Error("there is already a stone on this point")
        self.stones[point] = stone

        # First, take the stones of the other side
        var captured = 0
        for neighbor in self.neighbors(point):
            if self.stones[neighbor] == stone.opponent():
                var group = self.group(neighbor)
                if self.liberties(group) == 0:
                    captured += len(group)
                    for member in group:
                        self.stones[member] = .empty

        # Then, look at our own stones
        if self.liberties(self.group(point)) == 0:
            raise Error("the stone would have no liberties")
        return captured

    def owner(self, point: Int) -> Stone:
        """Returns the side that a point belongs to, or `.empty` if none."""
        if self.stones[point] != .empty:
            return self.stones[point]
        var black = False
        var white = False
        for member in self.group(point):
            for neighbor in self.neighbors(member):
                if self.stones[neighbor] == .black:
                    black = True
                elif self.stones[neighbor] == .white:
                    white = True
        match (black, white):
            case (True, False):
                return .black
            case (False, True):
                return .white
            case _:
                return .empty

    def score(self) -> Tuple[Int, Int]:
        """Returns the score of black and the score of white."""
        var black = 0
        var white = 0
        for point in range(len(self.stones)):
            match self.owner(point):
                case .black:
                    black += 1
                case .white:
                    white += 1
                case .empty:
                    pass
        return black, white
