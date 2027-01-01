# src/basic/collections/dict_remove_keys.mojo
def main() raises:
    var prices: Dict[String, Int] = {"apple": 3, "banana": 2, "cherry": 10}
    for name in List(prices.keys()):
        if prices[name] < 5:
            _ = prices.pop(name)
    print(prices)
