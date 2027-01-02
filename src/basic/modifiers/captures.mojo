# src/basic/modifiers/captures.mojo
def main():
    var k = 1
    var calls = 0

    def now(x: Int) {imm k, mut calls} -> Int:
        calls += 1
        return x + k

    def then(x: Int) {var k} -> Int:
        return x + k

    k = 100
    print(now(5))
    print(then(5))
    print(now(6))
    print("calls:", calls)
