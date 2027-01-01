# src/basic/collections/tuple_basics.py
def main():
    person = ("Ada", 36)
    print(person, len(person))
    print(person[0], "is", person[1], "years old.")

    # person[1] = 37 is a TypeError, so we need a new tuple
    person = (person[0], 37)
    print(person)

    name, age = person  # Unpack the tuple
    print(name, age)


main()
