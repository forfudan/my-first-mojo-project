# src/basic/files/read_lines.py
def main():
    with open("src/basic/files/shopping.txt", "r") as file:
        for number, line in enumerate(file, start=1):
            print(number, line.rstrip("\n"))


main()
