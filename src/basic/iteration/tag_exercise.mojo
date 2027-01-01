# src/basic/iteration/tag_exercise.mojo
@fieldwise_init
struct Tag:
    var name: String

    def __enter__(self):
        print("<", self.name, ">", sep="")

    def __exit__(self):
        print("</", self.name, ">", sep="")


def main():
    with Tag("ul"):
        for drink in ["tea", "coffee"]:
            with Tag("li"):
                print(drink)
