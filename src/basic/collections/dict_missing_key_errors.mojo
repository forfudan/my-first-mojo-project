# src/basic/collections/dict_missing_key_errors.mojo
# This code will not compile
def main():
    var prices: Dict[String, Int] = {"apple": 3, "banana": 2}
    if "apple" in prices:
        print(prices["apple"])
