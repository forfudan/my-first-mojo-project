# src/basic/string/palindrome_exercise.py
def is_palindrome(text: str) -> bool:
    return text == text[::-1]


def main():
    for text in ["level", "mojo", "上海自来水来自海上", "e\u0301te\u0301"]:
        print(text, is_palindrome(text))


main()
