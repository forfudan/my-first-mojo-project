# src/basic/matching/if_case_scope.mojo
# This code will not compile
def how_old(name: String, ages: Dict[String, Int]) -> String:
    if case .some(age) = ages.get(name):
        pass
    else:
        return String("I don't know ", name, " yet.")
    return String(name, " is ", age, ".")


def main():
    var ages: Dict[String, Int] = {"Python": 35, "Mojo": 3}
    print(how_old("Mojo", ages))
    print(how_old("Rust", ages))
