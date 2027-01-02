# src/advanced/mojo4py/fast_barrel.mojo
from std.os import abort
from std.python import PythonObject
from std.python.bindings import PythonModuleBuilder
from std.python.numpy import from_numpy_array


def count_empty_days(rain: Span[Float64, _]) -> Int:
    var level = 0.0
    var empty_days = 0
    for amount in rain:
        level = min(level + amount, 50.0)  # Not more than 50 liters
        level = max(level - 4.0, 0.0)  # Take 4 liters, if there are any
        if level == 0.0:
            empty_days += 1
    return empty_days


def py_count_empty_days(rain: PythonObject) raises -> PythonObject:
    var view = from_numpy_array[DType.float64](rain)
    return count_empty_days(view)


@export
def PyInit_fast_barrel() abi(.c) -> PythonObject:  # Name of the file
    try:
        var module = PythonModuleBuilder("fast_barrel")  # Name of the file
        module.def_function[py_count_empty_days]("count_empty_days")
        return module.finalize()
    except e:
        abort(t"Cannot create the module fast_barrel: {e}")
