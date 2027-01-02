# src/basic/functions/lambda_expression.mojo
def main():
    var double = lambda (x: Int) -> Int: x * 2
    print(double(21))
