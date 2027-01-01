# src/basic/collections/unique_words.mojo
from std.collections import Set


def main():
    var words: List[String] = ["the", "cat", "and", "the", "dog"]
    var seen = Set[String]()
    var unique: List[String] = []
    for word in words:
        if word not in seen:
            seen.add(word)
            unique.append(word)
    print(unique)
