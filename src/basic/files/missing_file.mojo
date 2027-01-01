# src/basic/files/missing_file.mojo
def main():
    try:
        with open("src/basic/files/diary.txt", "r") as file:
            print(file.read())
    except as e:
        print("Cannot read the diary:", e)
