# src/basic/functions/capture_errors.mojo
# This code will not compile
def main():
    var limit = 10

    def is_big(x: Int) -> Bool:
        return x > limit

    print(is_big(14))
