# src/basic/collections/stock_exercise.mojo
def main():
    var stock: Dict[String, Int] = {"apple": 3}
    stock["apple"] = stock.get("apple", 0) + 1
    print(stock)
