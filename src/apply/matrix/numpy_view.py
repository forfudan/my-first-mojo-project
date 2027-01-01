# src/apply/matrix/numpy_view.py
"""In NumPy, slicing and transposing give views; slicing a list gives a copy."""

import numpy as np

a = np.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
s = a[0:2, 1:3]
t = a.T
print(s.base is a, t.base is a)  # both share the elements of `a`
print(a.strides, s.strides, t.strides)  # in bytes: 8 bytes per element

a[0, 1] = 20.0  # NumPy lets you change `a` while the views are alive
print(s[0, 0], t[1, 0])

lst = [1.0, 2.0, 3.0]
part = lst[0:2]  # a new list
lst[0] = 10.0
print(part)
