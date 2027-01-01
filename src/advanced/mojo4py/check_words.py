# src/advanced/mojo4py/check_words.py
import random

import mojo.importer
import faster_words
import slow_words

for _ in range(10_000):
    a = "".join(random.choices("abcé日", k=random.randint(0, 8)))
    b = "".join(random.choices("abcé日", k=random.randint(0, 8)))
    assert faster_words.edit_distance(a, b) == slow_words.edit_distance(a, b)

print("All results are the same.")
