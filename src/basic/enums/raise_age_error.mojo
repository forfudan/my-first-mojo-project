# src/basic/enums/raise_age_error.mojo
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


def main():
    for text in ["42", "", "forty", "200"]:
        try:
            print("Age:", parse_age(text))
        except AgeError as e:
            match e.kind:
                case .empty:
                    print("Please enter your age.")
                case .not_a_number | .out_of_range:
                    print("Invalid age:", e)
