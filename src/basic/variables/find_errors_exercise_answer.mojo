# src/basic/variables/find_errors_exercise_answer.mojo
def main():
    var score = 80
    var bonus = 15
    score = score + bonus
    var grade: String
    if score > 90:
        grade = "A"
    else:
        grade = "B"
    var text = "95 points"
    print(grade, text)
