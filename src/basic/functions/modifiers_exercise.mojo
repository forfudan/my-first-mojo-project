# src/basic/functions/modifiers_exercise.mojo
def largest(imm numbers: List[Int]) -> Int:
    var result = numbers[0]
    for x in numbers:
        result = max(result, x)
    return result


def clear_negatives(mut numbers: List[Int]):
    for ref x in numbers:
        if x < 0:
            x = 0


def with_title(var names: List[String]) -> List[String]:
    names.insert(0, "Names")
    return names^


def main():
    var numbers: List[Int] = [3, -1, 7]
    clear_negatives(numbers)
    print(numbers, largest(numbers))

    var names: List[String] = ["Ada", "Bob"]
    print(with_title(names.copy()))  # `names` is still there
    print(with_title(names^))  # `names` is given away
