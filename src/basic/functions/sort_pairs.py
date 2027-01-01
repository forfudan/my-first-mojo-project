# src/basic/functions/sort_pairs.py
def main():
    people = [("Ada", 36), ("Bob", 41), ("Cyd", 29)]
    people.sort(key=lambda p: p[1], reverse=True)
    for name, age in people:
        print(name, age)


main()
