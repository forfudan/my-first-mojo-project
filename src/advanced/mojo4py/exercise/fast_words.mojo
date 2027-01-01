# src/advanced/mojo4py/exercise/fast_words.mojo
from std.os import abort
from std.python import PythonObject
from std.python.bindings import PythonModuleBuilder


def edit_distance(a: String, b: String) -> Int:
    """Returns the number of edits that turn `a` into `b`."""
    var x = List(a.codepoints())
    var y = List(b.codepoints())
    var previous = List(range(len(y) + 1))
    var current = List(range(len(y) + 1))
    for i in range(len(x)):
        current[0] = i + 1
        for j in range(len(y)):
            var cost = 0 if x[i] == y[j] else 1
            current[j + 1] = min(
                previous[j + 1] + 1, current[j] + 1, previous[j] + cost
            )
        swap(previous, current)
    return previous[len(y)]


def py_edit_distance(a: PythonObject, b: PythonObject) raises -> PythonObject:
    return edit_distance(String(py=a), String(py=b))


def count_differences(a: String, b: String) raises -> Int:
    """Returns the number of positions at which `a` and `b` differ."""
    var x = List(a.codepoints())
    var y = List(b.codepoints())
    if len(x) != len(y):
        raise Error("The words have different lengths.")
    var count = 0
    for i in range(len(x)):
        if x[i] != y[i]:
            count += 1
    return count


def py_count_differences(
    a: PythonObject, b: PythonObject
) raises -> PythonObject:
    return count_differences(String(py=a), String(py=b))


@export
def PyInit_fast_words() abi(.c) -> PythonObject:  # Name of the file
    try:
        var module = PythonModuleBuilder("fast_words")  # Name of the file
        module.def_function[py_edit_distance]("edit_distance")
        module.def_function[py_count_differences]("count_differences")
        return module.finalize()
    except e:
        abort(t"Cannot create the module fast_words: {e}")
