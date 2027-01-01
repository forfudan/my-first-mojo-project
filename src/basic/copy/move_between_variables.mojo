# src/basic/copy/move_between_variables.mojo
def main():
    var lst1: List[Int] = [1, 2, 3]
    var lst2 = lst1^  # Move the value of `lst1` into a new variable `lst2`
    print("lst2 =", lst2)

    var str1: String = "Hello"
    var str2 = str1^  # Move the value of `str1` into a new variable `str2`
    print("str2 =", str2)
