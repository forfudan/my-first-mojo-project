# src/basic/collections/dict_iteration.py
def main():
    prices: dict[str, int] = {"apple": 3, "banana": 2}

    for name in prices:
        print(name)

    for name, price in prices.items():
        print(name, "costs", price)

    for name in prices:
        prices[name] += 1
    print(prices)


main()
