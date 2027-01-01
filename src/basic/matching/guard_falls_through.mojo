# src/basic/matching/guard_falls_through.mojo
# This code will not compile
def how_old(name: String, ages: Dict[String, Int]) -> String:
    guard case .some(age) = ages.get(name) else:
        print("I don't know", name, "yet.")
    return String(name, " is ", age, ".")


def main():
    var ages: Dict[String, Int] = {"Python": 35, "Mojo": 3}
    print(how_old("Rust", ages))
