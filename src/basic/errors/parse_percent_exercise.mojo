# src/basic/errors/parse_percent_exercise.mojo
def parse_percent(text: String) raises -> Int:
    if not text.endswith("%"):
        raise Error("'" + text + "' does not end with %")
    var number = Int(text[byte=0 : text.byte_length() - 1])
    if number < 0 or number > 100:
        raise Error("'" + text + "' is not between 0% and 100%")
    return number


def main():
    var bad = 0
    for text in ["85%", "85", "abc%", "120%", "7%"]:
        try:
            print(parse_percent(text))
        except e:
            print("Error:", e)
            bad += 1
    print("Bad texts:", bad)
