# src/basic/matching/guard_age_gap.mojo
def age_gap(a: String, b: String, ages: Dict[String, Int]) -> String:
    guard a != b else:
        return "That is the same person."
    guard case .some(age_a) = ages.get(a) else:
        return String("I don't know ", a, " yet.")
    guard case .some(age_b) = ages.get(b) else:
        return String("I don't know ", b, " yet.")
    return String(a, " is ", age_a - age_b, " years older than ", b, ".")


def main():
    var ages: Dict[String, Int] = {"Python": 35, "Mojo": 3}
    print(age_gap("Python", "Mojo", ages))
    print(age_gap("Mojo", "Mojo", ages))
    print(age_gap("Python", "Rust", ages))
