# src/basic/collections/sort_by_count.py
def main():
    counts: dict[str, int] = {"cat": 1, "the": 3, "and": 2}
    pairs = [(count, word) for word, count in counts.items()]
    pairs.sort(reverse=True)
    for count, word in pairs:
        print(count, word)


main()
