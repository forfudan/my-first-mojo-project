# src/basic/collections/dict_basics.mojo
def main() raises:
    var prices: Dict[String, Int] = {"apple": 3, "banana": 2}
    prices["cherry"] = 10  # Add a new key
    prices["apple"] = 4  # Change the value of an existing key
    print(prices)
    print("An apple costs", prices["apple"])
    print("Number of keys:", len(prices))
    print("banana" in prices, "durian" in prices)
