# src/basic/enums/raise_age_error_with_context.mojo
enum AgeErrorKind:
    case empty
    case not_a_number
    case out_of_range


struct AgeError(Writable):
    var kind: AgeErrorKind
    var message: String

    def __init__(out self, kind: AgeErrorKind, message: String):
        self.kind = kind
        self.message = message

    def write_to(self, mut writer: Some[Writer]):
        writer.write(self.message)


def parse_age(text: String) raises AgeError -> Int:
    if text.byte_length() == 0:
        raise AgeError(.empty, "the text is empty")
    var age: Int
    try:
        age = Int(text)
    except:
        raise AgeError(.not_a_number, "not a number: " + text)
    if age < 0 or age > 150:
        raise AgeError(.out_of_range, "out of range: " + text)
    return age


def parse_ages(texts: List[String]) raises AgeError -> List[Int]:
    var ages = List[Int]()
    for i in range(len(texts)):
        try:
            ages.append(parse_age(texts[i]))
        except AgeError as e:
            raise AgeError(e.kind, "item " + String(i) + ": " + e.message)
    return ages^


def main():
    try:
        print(parse_ages(["42", "7", "forty"]))
    except AgeError as e:
        match e.kind:
            case .not_a_number:
                print("Invalid age:", e)
            case _:
                print("Something else went wrong:", e)
