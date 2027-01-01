# src/basic/collections/most_frequent_exercise.mojo
def most_frequent(words: List[String]) -> Tuple[String, Int]:
    var counts: Dict[String, Int] = {}
    for word in words:
        counts[word] = counts.get(word, 0) + 1

    var best_word = String("")
    var best_count = 0
    for entry in counts.items():
        if entry.value > best_count:
            best_word = entry.key
            best_count = entry.value
    return best_word, best_count


def main():
    var word, count = most_frequent(["the", "cat", "and", "the", "dog"])
    print(word, "appears", count, "times.")
