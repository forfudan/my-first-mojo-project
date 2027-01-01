# src/basic/files/lost_text.mojo
def main() raises:
    with open("src/basic/files/shopping.txt", "r") as file:
        file.write("tea\n")  # Nothing is written, and there is no error
        print("Added tea")

    with open("src/basic/files/shopping.txt", "r") as file:
        print(file.read())
