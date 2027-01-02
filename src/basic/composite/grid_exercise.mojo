# src/basic/composite/grid_exercise.mojo
def main():
    var row: List[Int] = [0, 0, 0]
    var grid: List[List[Int]] = [row.copy() for _ in range(2)]
    grid[0][0] = 1
    print(grid)
