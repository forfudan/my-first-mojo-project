# src/advanced/mojo4py/exercise/barrel_with_size.mojo
from std.os import abort
from std.python import PythonObject
from std.python.bindings import PythonModuleBuilder
from std.python.numpy import from_numpy_array


def count_empty_days(rain: Span[Float64, _], size: Float64) -> Int:
    var level = 0.0
    var empty_days = 0
    for amount in rain:
        level = min(level + amount, size)
        level = max(level - 4.0, 0.0)
        if level == 0.0:
            empty_days += 1
    return empty_days


def py_count_empty_days(
    rain: PythonObject, size: PythonObject
) raises -> PythonObject:
    var view = from_numpy_array[DType.float64](rain)
    return count_empty_days(view, Float64(py=size))


@export
def PyInit_barrel_with_size() abi(.c) -> PythonObject:  # Name of the file
    try:
        var module = PythonModuleBuilder("barrel_with_size")  # Name of the file
        module.def_function[py_count_empty_days]("count_empty_days")
        return module.finalize()
    except e:
        abort(t"Cannot create the module barrel_with_size: {e}")
