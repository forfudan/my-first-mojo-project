# src/advanced/ownership/first_look.py
class Notebook:
    def __init__(self, title):
        self.title = title
        print(self.title, "is created")

    def __del__(self):
        print(self.title, "is destroyed")


def main():
    a = Notebook("poems")
    b = Notebook("numbers")
    print("read", a.title)
    print("read", b.title)
    print("end of main")


main()
