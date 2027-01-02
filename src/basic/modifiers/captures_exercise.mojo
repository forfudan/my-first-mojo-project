# src/basic/modifiers/captures_exercise.mojo
def main():
    var price = 10
    var total = 0

    def buy(n: Int) {imm price, mut total}:
        total += n * price

    def old_price(n: Int) {var price} -> Int:
        return n * price

    buy(2)
    price = 20
    buy(1)
    print(total)
    print(old_price(3))
