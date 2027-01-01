# src/basic/collections/sort_by_count.mojo
def main():
    var counts: Dict[String, Int] = {"cat": 1, "the": 3, "and": 2}
    var pairs: List[Tuple[Int, String]] = []
    for entry in counts.items():
        pairs.append((entry.value, entry.key))
    sort(pairs)
    pairs.reverse()
    for count, word in pairs:
        print(count, word)
