# src/basic/enums/union_as_error_type.mojo
union AgeError(Writable):
    case empty()
    case not_a_number(String)
    case out_of_range(Int)


def parse_age(text: String) raises AgeError -> Int:
    if text.byte_length() == 0:
        raise AgeError.empty()
    var age: Int
    try:
        age = Int(text)
    except:
        raise AgeError.not_a_number(text)
    if age < 0 or age > 150:
        raise AgeError.out_of_range(age)
    return age


def main():
    for text in ["42", "", "forty", "200"]:
        try:
            print("Age:", parse_age(text))
        except AgeError as e:
            match e:
                case .empty():
                    print("Please enter your age.")
                case .not_a_number(t):
                    print("Not a number:", t)
                case .out_of_range(n):
                    print("Out of range:", n)
