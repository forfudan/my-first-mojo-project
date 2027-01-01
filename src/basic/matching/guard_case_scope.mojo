# src/basic/matching/guard_case_scope.mojo
def how_old(name: String, ages: Dict[String, Int]) -> String:
    guard case .some(age) = ages.get(name) else:
        return String("I don't know ", name, " yet.")
    return String(name, " is ", age, ".")


def main():
    var ages: Dict[String, Int] = {"Python": 35, "Mojo": 3}
    print(how_old("Mojo", ages))
    print(how_old("Rust", ages))
