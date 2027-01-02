# src/basic/composite/list_iteration.mojo
def main():
    var my_list: List[Int] = [1, 2, 3, 4, 5]
    for i in my_list:
        print(i, end=" ")
