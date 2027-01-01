# src/basic/string/string_first_word.mojo
def first_word(text: StringSpan) -> StringSpan[text.origin]:
    if case .some(idx) = text.find(" "):
        return text[byte=0:idx]
    return text

def main():
    var sentence = String("Mojo is a fast language")
    print(first_word(sentence))
    print(first_word("hello world"))
    print(first_word("Mojo"))
