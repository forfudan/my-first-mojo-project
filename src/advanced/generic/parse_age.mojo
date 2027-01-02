# src/advanced/generic/parse_age.mojo
union Parsed[T: Copyable & Deinitable](Copyable):
    case ok(Self.T)
    case error(String)

    def value_or(self, default: Self.T) -> Self.T:
        match self:
            case .ok(value):
                return value.copy()
            case .error(_):
                return default.copy()


def parse_age(text: String) -> Parsed[Int]:
    try:
        var age = Int(text)
        if age < 0:
            return .error("negative age: " + text)
        return .ok(age)
    except:
        return .error("not a number: " + text)


def main():
    for text in ["42", "-3", "forty"]:
        var result = parse_age(text)
        match result:
            case .ok(age):
                print("Age:", age)
            case .error(message):
                print("Error:", message)
        print("Age or 0:", result.value_or(0))
