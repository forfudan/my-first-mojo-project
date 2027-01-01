# src/basic/collections/tuple_basics.mojo
def main():
    var person = ("Ada", 36)
    print(person, len(person))
    print(person[0], "is", person[1], "years old.")

    person[1] = 37  # Mojo allows you to change an element
    print(person)

    var name, age = person  # Unpack the tuple
    print(name, age)
