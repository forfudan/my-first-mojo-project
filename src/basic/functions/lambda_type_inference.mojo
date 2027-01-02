# src/basic/functions/lambda_type_inference.mojo
def main():
    var numbers = [3, 1, 4, 2, 5]
    sort(numbers, lambda (a: Int, b: Int) -> Bool: a > b)  # Fully typed
    print(numbers)
    sort(numbers, lambda (a, b): a < b)  # Types inferred
    print(numbers)
