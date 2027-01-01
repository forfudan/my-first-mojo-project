# src/basic/matching/guard_age_gap.py
def age_gap(a: str, b: str, ages: dict[str, int]) -> str:
    if a == b:
        return "That is the same person."
    if (age_a := ages.get(a)) is None:
        return f"I don't know {a} yet."
    if (age_b := ages.get(b)) is None:
        return f"I don't know {b} yet."
    return f"{a} is {age_a - age_b} years older than {b}."


def main():
    ages = {"Python": 35, "Mojo": 3}
    print(age_gap("Python", "Mojo", ages))
    print(age_gap("Mojo", "Mojo", ages))
    print(age_gap("Python", "Rust", ages))


main()
