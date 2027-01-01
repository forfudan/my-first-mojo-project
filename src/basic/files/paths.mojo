# src/basic/files/paths.mojo
from std.pathlib import Path


def main() raises:
    var file = Path("src/basic/files") / "shopping.txt"
    print(file)
    if file.exists():
        print(file.read_text())
