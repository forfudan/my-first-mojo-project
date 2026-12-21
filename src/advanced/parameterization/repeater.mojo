# src/advanced/parameterization/repeater.mojo
struct Repeater[times: Int]:
    var text: String

    def __init__(out self, text: String):
        self.text = text

    def show(self):
        for _i in range(Self.times):
            print(self.text)


def main():
    var a = Repeater[2]("Hello")
    var b = Repeater[times=3]("Mojo")
    a.show()
    b.show()
    print("b repeats", b.times, "times")
