# src/basic/functions/sort_pairs.mojo
def main():
    var people: List[Tuple[String, Int]] = [("Ada", 36), ("Bob", 41), ("Cyd", 29)]
    sort[stable=True](people, lambda (a, b): a[1] > b[1])
    for name, age in people:
        print(name, age)
