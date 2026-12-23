# src/advanced/comptime/comptime_for_sentences.mojo
def print_sentence[times: Int](sentence: String):
    for _i in range(times):
        print(sentence)


def main():
    comptime for i in range(1, 4):
        print_sentence[i]("Line " + String(i))
