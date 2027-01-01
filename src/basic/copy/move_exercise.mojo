# src/basic/copy/move_exercise.mojo
def main():
    var name: String = "Ada"
    var scores: List[Int] = [90, 85]
    var other_name = name
    var other_scores = scores.copy()
    print(name, scores)
    print(other_name, other_scores)
