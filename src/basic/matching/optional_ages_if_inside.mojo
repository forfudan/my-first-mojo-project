# src/basic/matching/optional_ages_if_inside.mojo
def how_old(name: String, ages: Dict[String, Int]) -> String:
    match ages.get(name):
        case .some(age):
            if age < 18:
                return String(name, " is ", age, ". Too young for coffee.")
            else:
                return String(name, " is ", age, ".")
        case .none:
            return String("I don't know ", name, " yet.")


def main():
    var ages: Dict[String, Int] = {"Python": 35, "Mojo": 3}
    print(how_old("Python", ages))
    print(how_old("Mojo", ages))
    print(how_old("Rust", ages))
