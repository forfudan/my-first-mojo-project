# src/basic/string/palindrome_exercise.mojo
def is_palindrome(text: String) -> Bool:
    var backwards = String("")
    for c in text.graphemes_reversed():
        backwards += c
    return backwards == text


def main():
    for text in ["level", "mojo", "上海自来水来自海上", "e\u0301te\u0301"]:
        print(text, is_palindrome(text))
