# src/basic/variables/total_exercise.mojo
def main():
    var total = 0
    for price in range(1, 4):
        var total = total + price
        print(total)
    print("total:", total)
