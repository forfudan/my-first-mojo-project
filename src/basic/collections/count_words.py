# src/basic/collections/count_words.py
def main():
    words = ["the", "cat", "and", "the", "dog"]
    counts: dict[str, int] = {}
    for word in words:
        counts[word] = counts.get(word, 0) + 1
    print(counts)


main()
