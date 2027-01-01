# src/basic/copy/implicit_copy_between_variables_errors.mojo
# This does not compile since Mojo v1.0.0
def main():
    var lst1: List[Int] = [1, 2, 3]
    var lst2 = lst1
    lst1[0] = -1
    print("lst1 =", lst1)
    print("lst2 =", lst2)
