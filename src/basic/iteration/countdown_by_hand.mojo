# src/basic/iteration/countdown_by_hand.mojo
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
    var iterator = countdown.__iter__()
    var i: Int

    # Replacement for the for loop
    while True:
        try:
            i = iterator.__next__()
        except StopIteration:
            break
        print(i)
    # End of the replacement

    print("The countdown is still at", countdown.n)
