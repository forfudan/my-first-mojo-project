# src/basic/iteration/countdown.mojo
@fieldwise_init
struct Countdown(Copyable):
    var n: Int

    def __iter__(self) -> Self:
        return self.copy()

    def __next__(mut self) raises StopIteration -> Int:
        if self.n <= 0:
            raise StopIteration()
        self.n -= 1
        return self.n + 1


def main():
    var countdown = Countdown(3)
    for i in countdown:
        print(i)
    for i in countdown:
        print("again", i)
