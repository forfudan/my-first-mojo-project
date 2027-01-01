# src/basic/collections/group_words.py
def main():
    words = ["ant", "cat", "horse", "dog", "mouse"]
    groups: dict[int, list[str]] = {}
    for word in words:
        groups.setdefault(len(word), []).append(word)
    print(groups)

    groups[3].append("bee")  # Change the list in the dictionary
    short_words = groups[3].copy()  # Take a copy of the list
    print(short_words)


main()
