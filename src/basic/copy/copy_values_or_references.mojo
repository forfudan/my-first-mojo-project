# src/basic/copy/copy_values_or_references.mojo
def main():
    var lst1: List[Int] = [1, 2, 3]
    # `lst1` is a variable of type `List[Int]` at Address 1
    var lst2 = lst1.copy()
    # `lst2` is a variable of type `List[Int]` at Address 2
    lst1[0] = -1
    print("lst1 =", lst1)
    print("lst2 =", lst2)
