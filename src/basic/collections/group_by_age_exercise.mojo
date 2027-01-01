# src/basic/collections/group_by_age_exercise.mojo
def main():
    var people: List[Tuple[String, Int]] = [("Ada", 36), ("Bob", 41), ("Cyd", 36)]
    var groups: Dict[Int, List[String]] = {}
    for name, age in people:
        groups.setdefault(age, []).append(name)
    print(groups)
