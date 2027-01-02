# src/basic/matching/fill_in_exercise.mojo
def main():
    var command = "copy a.txt b.txt backup"
    match command.split():
        case ["copy", source, target]:
            print("1:", source, target)
        case ["move", *files]:
            print("2:", files)
        case ["copy", *files, folder]:
            print("3:", files, folder)
        case ["copy", first, *rest]:
            print("4:", first, rest)
        case _:
            print("5")
