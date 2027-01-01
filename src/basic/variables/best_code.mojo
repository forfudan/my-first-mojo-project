# src/basic/variables/best_code.mojo
def main():
    var roots: List[String] = ["wood", "water"]
    var mapping: List[String] = ["A", "C"]  # the current codes
    var current: List[Int] = [5, 2]  # the current costs, lower is better
    var codes: List[String] = ["A", "B", "C"]
    var costs: List[List[Int]] = [[5, 3, 4], [7, 8, 2]]  # one row for each root

    for i in range(len(roots)):
        var best = current[i]
        var best_code = mapping[i]
        for j in range(len(codes)):
            if costs[i][j] < best:
                best = costs[i][j]
                best_code = codes[j]
        mapping[i] = best_code
        print(roots[i], mapping[i])
