# src/advanced/mojo4py/exercise/use_barrel_with_size.py
import mojo.importer
import numpy as np
from barrel_with_size import count_empty_days

rain = np.array([5.0, 0.0, 0.0, 9.0, 0.0, 0.0])
print(count_empty_days(rain, 5.0))

table = np.array([[5.0, 0.0], [0.0, 8.0], [0.0, 0.0], [9.0, 2.0]])
print(count_empty_days(table[0], 50.0))

for rain in (table[:, 1], table):
    try:
        count_empty_days(rain, 50.0)
    except Exception as e:
        print("Error:", e)

print(count_empty_days(np.ascontiguousarray(table[:, 1]), 50.0))
