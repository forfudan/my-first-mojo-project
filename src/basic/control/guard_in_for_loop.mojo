# src/basic/control/guard_in_for_loop.mojo
def main():
    var my_list = [1, 2, 3, 4, 5]
    for i in my_list:
        guard i % 2 == 1 else: continue  # Skip even numbers
        print(i, "*", i, "=", i * i)
