# src/basic/collections/list_of_tuples.mojo
def main():
    var people: List[Tuple[String, Int]] = [("Ada", 36), ("Bob", 41)]
    people.append(("Cyd", 36))
    for name, age in people:
        print(name, "is", age)

    var names: List[String] = ["Ada", "Bob"]
    var cities: List[String] = ["London", "Paris"]
    for i, name in enumerate(names):
        print(i, name)
    for name, city in zip(names, cities):
        print(name, "lives in", city)
