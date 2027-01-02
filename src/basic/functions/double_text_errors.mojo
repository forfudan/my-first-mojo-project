# src/basic/functions/double_text_errors.mojo
# This code will not compile
def double_text(text: String) -> Int:
    return Int(text) * 2


def main() raises:
    print(double_text("21"))
