# src/basic/errors/which_blocks_exercise.mojo
def check(age: Int) raises:
    try:
        print("try")
        if age < 0:
            raise Error("negative age")
    except e:
        print("except:", e)
    else:
        print("else")
        if age > 150:
            raise Error("too old")
    finally:
        print("finally")
    print("end")


def main():
    for age in [30, -1, 200]:
        print("---", age)
        try:
            check(age)
        except e:
            print("main:", e)
