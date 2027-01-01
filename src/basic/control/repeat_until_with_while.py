# src/basic/control/repeat_until_with_while.py
def main():
    prev = 0
    curr = 1
    threshold = 1_000_000_000

    while True:
        prev, curr = curr, prev + curr
        if curr > threshold:
            break

    print("First Fibonacci number > ", threshold, ": ", curr, sep="")

main()
