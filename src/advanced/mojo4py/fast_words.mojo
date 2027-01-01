# src/advanced/mojo4py/fast_words.mojo
from std.os import abort
from std.python import PythonObject
from std.python.bindings import PythonModuleBuilder


def edit_distance(a: String, b: String) -> Int:
    """Returns the number of edits that turn `a` into `b`."""
    var x = List(a.codepoints())
    var y = List(b.codepoints())
    var previous = List(range(len(y) + 1))
    for i in range(len(x)):
        var current: List[Int] = [i + 1]
        for j in range(len(y)):
            var cost = 0 if x[i] == y[j] else 1
            current.append(
                min(previous[j + 1] + 1, current[j] + 1, previous[j] + cost)
            )
        previous = current^
    return previous[len(y)]


def py_edit_distance(a: PythonObject, b: PythonObject) raises -> PythonObject:
    return edit_distance(String(py=a), String(py=b))


@export
def PyInit_fast_words() abi(.c) -> PythonObject:  # Name of the file
    try:
        var module = PythonModuleBuilder("fast_words")  # Name of the file
        module.def_function[py_edit_distance]("edit_distance")
        return module.finalize()
    except e:
        abort(t"Cannot create the module fast_words: {e}")
