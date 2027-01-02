# src/extend/chinese_calendar/animal_exercise.mojo
from chinese import to_chinese


def animal(year: Int, month: Int, day: Int) raises -> String:
    var animals = [
        "Rat 鼠", "Ox 牛", "Tiger 虎", "Rabbit 兔", "Dragon 龍", "Snake 蛇",
        "Horse 馬", "Goat 羊", "Monkey 猴", "Rooster 雞", "Dog 狗", "Pig 豬",
    ]
    return animals[(to_chinese(year, month, day).year - 4) % 12]


def main() raises:
    print(animal(2027, 2, 5))
    print(animal(2027, 2, 6))
