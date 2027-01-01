# src/advanced/mojo4py/slow_words.py
def edit_distance(a, b):
    """Returns the number of edits that turn `a` into `b`."""
    previous = list(range(len(b) + 1))
    for i in range(len(a)):
        current = [i + 1]
        for j in range(len(b)):
            cost = 0 if a[i] == b[j] else 1
            current.append(
                min(previous[j + 1] + 1, current[j] + 1, previous[j] + cost)
            )
        previous = current
    return previous[len(b)]
