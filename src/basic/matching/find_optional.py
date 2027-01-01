# src/basic/matching/find_optional.py
def main():
    text = "Mojo is fast"

    if (i := text.find("fast")) != -1:
        print("'fast' starts at", i)

    if text.find("slow") == -1:
        print("'slow' is not found")

    pos = text.find("Mojo")
    print(pos, bool(pos))


main()
