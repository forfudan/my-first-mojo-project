# src/basic/files/write_and_read.py
def main():
    with open("src/basic/files/shopping.txt", "w") as file:
        file.write("coffee\n")
        file.write("more coffee\n")

    with open("src/basic/files/shopping.txt", "r") as file:
        print(file.read())


main()
