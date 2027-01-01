# src/basic/copy/create_reference_of_a_variable.mojo
def main():
    var lst1: List[Int] = [1, 2, 3]
    # `lst1` is a variable of type `List[Int]` at Address 1
    ref lst2 = lst1
    # `lst2` is a reference to the variable `lst1` of type `List[Int]` at Address 1
    lst1[0] = -1
    print("lst1 =", lst1)
    print("lst2 =", lst2)
