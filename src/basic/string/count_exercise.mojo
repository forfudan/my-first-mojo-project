# src/basic/string/count_exercise.mojo
def main():
    for text in ["Zo\u00eb \U0001f44d\U0001f3fd", "Zoe\u0308 \U0001f44d\U0001f3fd"]:
        print(
            text,
            text.count_graphemes(),
            text.count_codepoints(),
            text.byte_length(),
        )
