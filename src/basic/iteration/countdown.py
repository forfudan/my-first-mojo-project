# src/basic/iteration/countdown.py
class Countdown:
    def __init__(self, n):
        self.n = n

    def __iter__(self):
        return self

    def __next__(self):
        if self.n <= 0:
            raise StopIteration
        self.n -= 1
        return self.n + 1


def main():
    countdown = Countdown(3)
    for i in countdown:
        print(i)
    for i in countdown:
        print("again", i)


main()
