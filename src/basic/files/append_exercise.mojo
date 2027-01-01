# src/basic/files/append_exercise.mojo
def add_item(path: String, item: String) raises:
    with open(path, "a") as file:
        file.write(item, "\n")


def main() raises:
    var path = "src/basic/files/list.txt"
    with open(path, "w") as file:
        file.write("coffee\n")

    add_item(path, "milk")
    add_item(path, "sugar")

    with open(path, "r") as file:
        print(file.read())
