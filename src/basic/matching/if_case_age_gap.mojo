# src/basic/matching/if_case_age_gap.mojo
def age_gap(a: String, b: String, ages: Dict[String, Int]) -> String:
    if case .some(age_a) = ages.get(a):
        if case .some(age_b) = ages.get(b):
            return String(a, " is ", age_a - age_b, " years older than ", b, ".")
        else:
            return String("I don't know ", b, " yet.")
    else:
        return String("I don't know ", a, " yet.")


def main():
    var ages: Dict[String, Int] = {"Python": 35, "Mojo": 3}
    print(age_gap("Python", "Mojo", ages))
    print(age_gap("Python", "Rust", ages))
