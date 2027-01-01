# src/basic/collections/group_words.mojo
def main() raises:
    var words: List[String] = ["ant", "cat", "horse", "dog", "mouse"]
    var groups: Dict[Int, List[String]] = {}
    for word in words:
        groups.setdefault(word.byte_length(), []).append(word)
    print(groups)

    groups[3].append("bee")  # Change the list in the dictionary
    var short_words = groups[3].copy()  # Take a copy of the list
    print(short_words)
