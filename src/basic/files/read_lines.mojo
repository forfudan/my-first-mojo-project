# src/basic/files/read_lines.mojo
def main() raises:
    var text: String
    with open("src/basic/files/shopping.txt", "r") as file:
        text = file.read()

    for number, line in enumerate(text.splitlines(), start=1):
        print(number, line)
