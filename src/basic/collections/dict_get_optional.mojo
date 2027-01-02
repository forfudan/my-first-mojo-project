# src/basic/collections/dict_get_optional.mojo
def main():
    var prices: Dict[String, Int] = {"apple": 3, "water": 0}
    for name in ["apple", "water", "durian"]:
        var price = prices.get(name)
        if price:
            print(name, "costs", price.value())
        else:
            print("We do not sell", name)
