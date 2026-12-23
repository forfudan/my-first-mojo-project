# src/advanced/comptime/comptime_assert.mojo
# This code will not compile
def repeat[times: Int](text: String):
    comptime assert times > 0, "times must be positive"
    for _i in range(times):
        print(text)


def main():
    repeat[2]("Hello")
    repeat[0]("Hello")
