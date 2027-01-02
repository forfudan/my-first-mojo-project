# src/basic/functions/greet_exercise.mojo
def greet(name: String, greeting: String = "Hello", times: Int = 1):
    for _ in range(times):
        print(greeting, name)


def main():
    greet("Ada", "Good morning", 2)
    greet(greeting="Good evening", name="Bob")
    greet("Cyd", "Good night")
