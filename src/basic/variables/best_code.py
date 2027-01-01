# src/basic/variables/best_code.py
def main():
    roots = ["wood", "water"]
    mapping = ["A", "C"]  # the current codes
    current = [5, 2]  # the current costs, lower is better
    codes = ["A", "B", "C"]
    costs = [[5, 3, 4], [7, 8, 2]]  # one row for each root

    for i in range(len(roots)):
        best = current[i]
        for j in range(len(codes)):
            if costs[i][j] < best:
                best = costs[i][j]
                best_code = codes[j]
        mapping[i] = best_code
        print(roots[i], mapping[i])


main()
