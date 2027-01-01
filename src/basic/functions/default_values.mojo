# src/basic/functions/default_values.mojo
def greet(name: String, greeting: String = "Hello", times: Int = 1):
    for _ in range(times):
        print(greeting, name)


def main():
    greet("Ada")
    greet("Ada", "Good morning")
    greet("Ada", times=2)
