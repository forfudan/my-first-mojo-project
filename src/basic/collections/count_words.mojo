# src/basic/collections/count_words.mojo
def main():
    var words: List[String] = ["the", "cat", "and", "the", "dog"]
    var counts: Dict[String, Int] = {}
    for word in words:
        counts[word] = counts.get(word, 0) + 1
    print(counts)
