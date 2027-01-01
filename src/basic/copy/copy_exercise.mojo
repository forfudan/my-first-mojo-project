# src/basic/copy/copy_exercise.mojo
def main():
    var a: List[Int] = [1, 2, 3]
    var b = a.copy()
    ref c = a
    a.append(4)
    b[0] = 0
    print(a)
    print(b)
    print(c)
