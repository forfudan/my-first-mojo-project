# src/basic/errors/handle_io_error.py
def main():
    try:
        f = open("divisor.txt", "r")
        y = int(f.read())
        f.close()
        print("The number is", y)
    except OSError as e:
        print("Cannot read the file:", e)
    except Exception as e:
        print("Cannot convert the text to an integer:", e)


main()
