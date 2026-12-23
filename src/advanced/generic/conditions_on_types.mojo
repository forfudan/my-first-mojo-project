# src/advanced/generic/conditions_on_types.mojo
trait Animal:
    def get_name(self) -> String:
        ...

    def speech(self) raises -> String:
        ...


trait Measurable:
    def length(self) -> Int:
        ...


struct Cat(Animal, Measurable):
    var name: String
    var food: String

    def __init__(out self, name: String, food: String):
        self.name = name
        self.food = food

    def get_name(self) -> String:
        return self.name

    def speech(self) raises -> String:
        return String("Meow! I love {}.").format(self.food)

    def length(self) -> Int:
        return self.name.byte_length()


struct Fish(Animal):
    var name: String

    def __init__(out self, name: String):
        self.name = name

    def get_name(self) -> String:
        return self.name

    def speech(self) raises -> String:
        return String("...")


def who_says_what[T: Animal](animal: T) raises:
    print(animal.get_name(), "says:", animal.speech())
    comptime if conforms_to(T, Measurable):
        print("The mysterious number of me is:", animal.length())
    else:
        print("I do not have a mysterious number.")


def kind_of[T: Animal]() -> String:
    comptime match T:
        case == Cat:
            return "a cat"
        case == Fish:
            return "a fish"
        case _:
            return "an unknown animal"


def mysterious_number[U: AnyType](animal: U) where conforms_to(U, Measurable):
    print("The mysterious number of me is:", animal.length())


def main() raises:
    var saku = Cat("Saku", "chicken")
    var nemo = Fish("Nemo")
    who_says_what(saku)
    who_says_what(nemo)
    print(saku.get_name(), "is", kind_of[Cat]())
    print(nemo.get_name(), "is", kind_of[Fish]())
    mysterious_number(saku)
