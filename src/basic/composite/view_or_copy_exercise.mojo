# src/basic/composite/view_or_copy_exercise.mojo
def main():
    var prices: List[Int] = [30, 10, 20, 40]
    var view = prices[1:3]
    var copy = List(prices[1:3])
    prices[1] = 99
    print(view[0], copy[0])
