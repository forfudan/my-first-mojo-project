# src/basic/functions/short_words_exercise.mojo
def main():
    var words: List[String] = ["banana", "fig", "apple"]
    sort(words, lambda (a, b): a.byte_length() < b.byte_length())
    print(words)
