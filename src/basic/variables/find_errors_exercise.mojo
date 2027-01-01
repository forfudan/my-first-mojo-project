# src/basic/variables/find_errors_exercise.mojo
# This code will not compile
def main():
    var score = 80
    bonus = 15
    score = score + bonus
    if score > 90:
        var grade = "A"
    else:
        var grade = "B"
    score = "95 points"
    print(grade, score)
