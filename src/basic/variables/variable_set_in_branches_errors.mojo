# src/basic/variables/variable_set_in_branches_errors.mojo
# This code will not compile
def main():
    var temperature = 31
    if temperature > 30:
        var advice = "Stay at home"
    else:
        var advice = "Go for a walk"
    print(advice)
