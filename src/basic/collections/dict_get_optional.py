# src/basic/collections/dict_get_optional.py
def main():
    prices = {"apple": 3, "water": 0}
    for name in ["apple", "water", "durian"]:
        price = prices.get(name)
        if price is not None:
            print(name, "costs", price)
        else:
            print("We do not sell", name)


main()
