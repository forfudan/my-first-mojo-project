# src/basic/functions/lambda_not_fully_typed.mojo
def main():
    var double = lambda x: x * 2
    print(double(21))
