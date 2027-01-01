# src/basic/matching/find_optional.mojo
def main():
    var text = "Mojo is fast"

    if case .some(i) = text.find("fast"):
        print("'fast' starts at", i)

    if case .none = text.find("slow"):
        print("'slow' is not found")

    var pos = text.find("Mojo")
    print(pos, Bool(pos))
