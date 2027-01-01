# src/advanced/mojo4py/exercise/use_count_differences.py
import mojo.importer
from fast_words import count_differences

print(count_differences("mojo", "moto"))

try:
    count_differences("mojo", "python")
except Exception as e:
    print("Error:", e)
