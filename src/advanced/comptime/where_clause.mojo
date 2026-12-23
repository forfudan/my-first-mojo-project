# src/advanced/comptime/where_clause.mojo
# This code will not compile
def repeat[times: Int](text: String) where times > 0 else "times must be positive":
    for _i in range(times):
        print(text)


def main():
    repeat[2]("Hello")
    repeat[0]("Hello")
