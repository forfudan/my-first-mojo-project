# src/basic/composite/list_assignment_with_only_equal_sign.mojo
def main():
    var lst1: List[List[Int]] = [[1, 2], [3, 4]]
    var lst2 = lst1
    print("lst1 =", lst1)
    print("lst2 =", lst2)
