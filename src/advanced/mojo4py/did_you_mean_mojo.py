# src/advanced/mojo4py/did_you_mean_mojo.py
import random
import string
import time

import mojo.importer
from fast_words import edit_distance


def closest(word, words):
    return min(words, key=lambda w: edit_distance(word, w))


def main():
    print("Did you mean:", closest("pyhton", ["python", "mojo", "rust"]))

    # 20,000 words of 4 to 12 random letters, always the same ones
    random.seed(1)
    words = []
    for _ in range(20_000):
        length = random.randint(4, 12)
        words.append("".join(random.choices(string.ascii_lowercase, k=length)))

    start = time.perf_counter()
    closest("information", words)
    end = time.perf_counter()
    print(f"Time: {(end - start) * 1000:.0f} ms")


main()
