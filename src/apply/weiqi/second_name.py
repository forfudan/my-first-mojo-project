# src/apply/weiqi/second_name.py
def main():
    board = ["·", "·", "·"]
    previous = board  # not a copy, but a second name
    board[1] = "●"
    print(board == previous)


main()
