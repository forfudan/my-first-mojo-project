# src/misc/from_python_to_mojo.mojo
# The right column of the tables in "From Python to Mojo"
import std.math as math
from std.collections import Set
from std.os.path import exists
from std.python import Python
from std.testing import assert_equal, assert_false, assert_true
from std.time import perf_counter
from decimo import BInt

comptime SIZE = 10


def variables() raises:
    var x = 5
    var y: Int = 5
    assert_equal(x, y)
    var a = [1, 2, 3]
    var l: List[Int] = [1, 2, 3]
    var b = l.copy()
    ref c = l
    c[0] = 9
    assert_equal(b[0], 1)
    assert_equal(l[0], 9)
    assert_equal(len(a), SIZE - 7)
    var row: List[Int] = [1, 2]
    var rows: List[List[Int]] = []
    rows.append(row.copy())
    rows.append(row^)
    assert_equal(len(rows), 2)


def numbers() raises:
    var a = 7
    var b = 2
    assert_equal(Float64(a) / Float64(b), 3.5)
    assert_equal(String(BInt(2) ** 100), "1267650600228229401496703205376")
    assert_equal(Int("42"), 42)
    assert_equal(Float64("2.5"), 2.5)
    assert_equal(String(42), "42")
    var x = 2.9
    assert_equal(Int(x), 2)


def strings() raises:
    var s: String = "héllo"
    assert_equal(s.count_codepoints(), 5)
    assert_equal(String(s[codepoint=0]), "h")
    var part = String(s[codepoint=1:3])
    assert_equal(part, "él")
    var name = "Ann"
    print(t"Hello, {name}!")
    assert_equal(String(t"Hello, {name}!"), "Hello, Ann!")
    var x = 2.567
    assert_equal(String(t"{round(x, 2)}"), "2.57")
    if case .some(i) = s.find("h"):
        assert_equal(i, 0)
    assert_true("z" not in s)


def lists() raises:
    var lst: List[Int] = []
    lst.append(3)
    lst.append(1)
    lst.append(2)
    assert_equal(lst[len(lst) - 1], 2)
    assert_equal(len(lst[: len(lst) - 1]), 2)
    var rest = List(lst[1:])
    assert_equal(len(rest), 2)
    assert_equal(len(lst + rest.copy()), 5)
    var ordered = lst.copy()
    sort(ordered)
    assert_equal(ordered[0], 1)
    sort(ordered, lambda (a, b): a > b)
    assert_equal(ordered[0], 3)
    var total = 0
    for x in lst:
        total += x
    assert_equal(total, 6)
    for ref x in lst:
        x += 1
    assert_equal(lst[0], 4)


def dictionaries() raises:
    var d: Dict[String, Int] = {}
    d["tea"] = 3
    assert_equal(d["tea"], 3)
    assert_equal(d.get("coffee", 0), 0)
    for entry in d.items():
        assert_equal(entry.key, "tea")
        assert_equal(entry.value, 3)
    var seen = Set[Int]()
    seen.add(1)
    assert_true(1 in seen)


def power(base: Int, exponent: Int = 2) -> Int:
    return base**exponent


def add_one(mut numbers: List[Int]):
    numbers.append(1)


def total(*numbers: Int) -> Int:
    var result = 0
    for n in numbers:
        result += n
    return result


def min_max(a: Int, b: Int) -> Tuple[Int, Int]:
    return min(a, b), max(a, b)


def first_even(numbers: List[Int]) -> Optional[Int]:
    for n in numbers:
        if n % 2 == 0:
            return n
    return None


def functions() raises:
    assert_equal(power(3), 9)
    var l: List[Int] = []
    add_one(l)
    assert_equal(len(l), 1)
    assert_equal(total(1, 2, 3), 6)
    assert_true(first_even([1, 3]) is None)
    var low, high = min_max(5, 2)
    assert_equal(low * 10 + high, 25)
    var double = lambda (x: Int): x * 2
    assert_equal(double(4), 8)


def check(age: Int) raises:
    if age < 0:
        raise Error("negative age")


def errors() raises:
    try:
        check(-1)
    except e:
        assert_equal(String(e), "negative age")
    with open("pixi.toml", "r") as file:
        var count = 0
        for line in file.read().splitlines():
            count += line.byte_length()
        assert_true(count > 0)
    assert_true(exists("pixi.toml"))


@fieldwise_init
struct Point(Copyable, Equatable, Writable):
    comptime dimensions = 2
    var x: Int
    var y: Int

    def move(mut self, dx: Int):
        self.x += dx

    @staticmethod
    def origin() -> Self:
        return Self(0, 0)


struct Temperature(Writable):
    var value: Int

    def __init__(out self, value: Int):
        self.value = value

    def write_to(self, mut writer: Some[Writer]):
        writer.write(self.value, " °C")


enum Color(Writable):
    case red
    case green


union IntOrText(Copyable):
    case number(Int)
    case text(String)


trait Animal:
    def name(self) -> String:
        ...


@fieldwise_init
struct Cat(Animal):
    def name(self) -> String:
        return "cat"


struct Stack[T: Movable & Deinitable]:
    var items: List[Self.T]

    def __init__(out self):
        self.items = []


def types() raises:
    assert_equal(Cat().name(), "cat")
    assert_equal(len(Stack[Int]().items), 0)
    var p = Point.origin()
    p.move(3)
    print(p)
    assert_true(p == Point(3, 0))
    assert_equal(Point.dimensions, 2)
    assert_equal(String(Temperature(20)), "20 °C")
    assert_false(Color.red == Color.green)
    var items: List[IntOrText] = [.number(1), .text("a")]
    assert_equal(len(items), 2)


def modules() raises:
    assert_equal(math.sqrt(9.0), 3.0)
    var decimal = Python.import_module("decimal")
    assert_equal(String(decimal.Decimal("1.5")), "1.5")
    var start = perf_counter()
    assert_true(perf_counter() >= start)


def main() raises:
    variables()
    numbers()
    strings()
    lists()
    dictionaries()
    functions()
    errors()
    types()
    modules()
