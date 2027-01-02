# src/basic/composite/last_price_exercise.mojo
def main():
    var prices: List[Int] = [30, 10, 20]
    prices.append(40)
    print("last price:", prices[len(prices) - 1])
