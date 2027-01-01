# src/basic/enums/raise_age_error.py
class AgeError(ValueError):
    pass


class EmptyAge(AgeError):
    pass


class NotANumber(AgeError):
    pass


class OutOfRange(AgeError):
    pass


def parse_age(text: str) -> int:
    if len(text) == 0:
        raise EmptyAge("the text is empty")
    try:
        age = int(text)
    except ValueError:
        raise NotANumber(f"not a number: {text}")
    if age < 0 or age > 150:
        raise OutOfRange(f"out of range: {text}")
    return age


def main():
    for text in ["42", "", "forty", "200"]:
        try:
            print("Age:", parse_age(text))
        except EmptyAge:
            print("Please enter your age.")
        except (NotANumber, OutOfRange) as e:
            print("Invalid age:", e)


main()
