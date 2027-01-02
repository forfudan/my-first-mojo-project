# src/basic/modifiers/longest_word.mojo
def longest(imm words: List[String]) -> String:
    var result = ""
    for word in words:
        if word.byte_length() > result.byte_length():
            result = word
    return result


def main():
    var a: List[String] = ["Mojo", "Miji", "is", "interesting"]
    print(longest(a))
    print(a)
