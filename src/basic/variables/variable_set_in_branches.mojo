# src/basic/variables/variable_set_in_branches.mojo
def main():
    var temperature = 31
    var advice: String  # Declare it here, without a value
    if temperature > 30:
        advice = "Stay at home"
    else:
        advice = "Go for a walk"
    print(advice)
