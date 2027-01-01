# src/basic/collections/common_words_exercise.mojo
def main():
    var text_a: String = "the cat and the dog"
    var text_b: String = "a dog and a bird"
    var words_a = {String(word) for word in text_a.split()}
    var words_b = {String(word) for word in text_b.split()}
    print(words_a & words_b)
