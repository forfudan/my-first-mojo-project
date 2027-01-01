# src/basic/collections/count_words_of_text.mojo
def main():
    var text: String = "the cat and the dog"
    var counts: Dict[String, Int] = {}
    for part in text.split():
        var word = String(part)
        counts[word] = counts.get(word, 0) + 1
    print(counts)
