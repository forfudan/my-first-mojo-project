# src/advanced/mojo4py/use_barrel.py
import mojo.importer
import numpy as np
from fast_barrel import count_empty_days

rain = np.array([5.0, 0.0, 0.0, 9.0, 0.0, 0.0])
print(count_empty_days(rain))
