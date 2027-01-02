# src/basic/functions/lambda_type_inference.py
def main():
    numbers = [3, 1, 4, 2, 5]
    numbers.sort(key=lambda x: -x)
    print(numbers)
    numbers.sort(key=lambda x: x)
    print(numbers)


main()
