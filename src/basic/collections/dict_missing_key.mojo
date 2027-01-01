# src/basic/collections/dict_missing_key.mojo
def main():
    var prices: Dict[String, Int] = {"apple": 3, "banana": 2}
    print(prices.get("apple", 0))
    print(prices.get("durian", 0))

    try:
        print(prices["durian"])
    except:
        print("We do not sell durians.")
