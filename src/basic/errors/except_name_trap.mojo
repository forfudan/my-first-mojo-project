# src/basic/errors/except_name_trap.mojo
def main():
    try:
        var n = Int("forty")
        print(n)
    except ValueError:
        print("Caught:", ValueError)
