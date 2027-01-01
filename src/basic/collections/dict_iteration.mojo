# src/basic/collections/dict_iteration.mojo
def main():
    var prices: Dict[String, Int] = {"apple": 3, "banana": 2}

    for name in prices:
        print(name)

    for entry in prices.items():
        print(entry.key, "costs", entry.value)

    for ref entry in prices.items():
        entry.value += 1
    print(prices)
