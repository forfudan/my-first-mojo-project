# src/basic/iteration/countdown_generator.py
def countdown(n):
    while n > 0:
        yield n
        n -= 1


def main():
    for i in countdown(3):
        print(i)


main()
