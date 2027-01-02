# My First Mojo Project

This repository contains the example programs of the [Mojo Miji](https://mojo-lang.com), a free online book that teaches Mojo to Python users. The programs are compatible with Mojo v1.3.0.

## Run the programs

You need [pixi](https://pixi.sh), which installs Mojo and the other packages for you. If you do not have it yet, see the chapter [Install pixi and extension](https://mojo-lang.com/start/pixi). The project works on macOS (Apple silicon) and Linux (x86-64), and on Windows with WSL. Then, clone this repository and run a program:

```bash
git clone https://github.com/forfudan/my-first-mojo-project.git
cd my-first-mojo-project
pixi run mojo src/start/count_primes.mojo
```

Many programs also have a version in Python, with the same name:

```bash
pixi run python src/start/count_primes.py
```

Some programs do not compile or stop with an error. This is on purpose, because the book uses them to explain the errors.

## Find the programs of a chapter

| Part        | Chapter                                                                     | Folder                                                               |
| ----------- | --------------------------------------------------------------------------- | -------------------------------------------------------------------- |
| I. Start    | [My first Mojo program](https://mojo-lang.com/start/hello)                  | [`src/start`](src/start)                                             |
| II. Move    | [Convert Python code into Mojo](https://mojo-lang.com/move/examples)        | [`src/move`](src/move)                                               |
| III. Basic  | [Variables](https://mojo-lang.com/basic/variables)                          | [`src/basic/variables`](src/basic/variables)                         |
|             | [Data types - basic](https://mojo-lang.com/basic/types)                     | [`src/basic/types`](src/basic/types)                                 |
|             | [Copy and move](https://mojo-lang.com/basic/copy)                           | [`src/basic/copy`](src/basic/copy)                                   |
|             | [Data types - composite](https://mojo-lang.com/basic/composite)             | [`src/basic/composite`](src/basic/composite)                         |
|             | [Data types - dict, set, tuple](https://mojo-lang.com/basic/collections)    | [`src/basic/collections`](src/basic/collections)                     |
|             | [Data type - string](https://mojo-lang.com/basic/string)                    | [`src/basic/string`](src/basic/string)                               |
|             | [Functions](https://mojo-lang.com/basic/functions)                          | [`src/basic/functions`](src/basic/functions)                         |
|             | [Functions - mutability](https://mojo-lang.com/basic/modifiers)             | [`src/basic/modifiers`](src/basic/modifiers)                         |
|             | [Control flows](https://mojo-lang.com/basic/control)                        | [`src/basic/control`](src/basic/control)                             |
|             | [Error handling and raises](https://mojo-lang.com/basic/errors)             | [`src/basic/errors`](src/basic/errors)                               |
|             | [Structs](https://mojo-lang.com/basic/structs)                              | [`src/basic/structs`](src/basic/structs)                             |
|             | [Pattern matching](https://mojo-lang.com/basic/matching)                    | [`src/basic/matching`](src/basic/matching)                           |
|             | [Enums and unions](https://mojo-lang.com/basic/enums)                       | [`src/basic/enums`](src/basic/enums)                                 |
|             | [Modules and packages](https://mojo-lang.com/basic/packages)                | [`src/basic/packages`](src/basic/packages)                           |
|             | [Read and write files](https://mojo-lang.com/basic/files)                   | [`src/basic/files`](src/basic/files)                                 |
|             | [Use Python in Mojo](https://mojo-lang.com/basic/py4mojo)                   | [`src/basic/py4mojo`](src/basic/py4mojo)                             |
| IV. Apply   | [Weiqi in Mojo](https://mojo-lang.com/apply/weiqi)                          | [`src/apply/weiqi`](src/apply/weiqi)                                 |
|             | [Calendar app in Mojo](https://mojo-lang.com/apply/calendar)                | [`src/apply/calendar`](src/apply/calendar)                           |
|             | [Use Mojo in Python](https://mojo-lang.com/advanced/mojo4py)                | [`src/advanced/mojo4py`](src/advanced/mojo4py)                       |
| V. Advanced | [Structs - special methods](https://mojo-lang.com/basic/iteration)          | [`src/basic/iteration`](src/basic/iteration)                         |
|             | [Parameterization](https://mojo-lang.com/advanced/parameterization)         | [`src/advanced/parameterization`](src/advanced/parameterization)     |
|             | [Data type - SIMD](https://mojo-lang.com/advanced/simd)                     | [`src/advanced/simd`](src/advanced/simd)                             |
|             | [Compile-time programming](https://mojo-lang.com/advanced/comptime)         | [`src/advanced/comptime`](src/advanced/comptime)                     |
|             | [Generic and traits](https://mojo-lang.com/advanced/generic)                | [`src/advanced/generic`](src/advanced/generic)                       |
|             | [Functions as arguments](https://mojo-lang.com/advanced/function-arguments) | [`src/advanced/function_arguments`](src/advanced/function_arguments) |
|             | [Ownership](https://mojo-lang.com/advanced/ownership)                       | [`src/advanced/ownership`](src/advanced/ownership)                   |
|             | [References and pointers](https://mojo-lang.com/advanced/references)        | [`src/advanced/references`](src/advanced/references)                 |
|             | [Lifetimes and origins](https://mojo-lang.com/advanced/lifetimes)           | [`src/advanced/lifetimes`](src/advanced/lifetimes)                   |
|             | [Unsafe Mojo](https://mojo-lang.com/advanced/unsafe)                        | [`src/advanced/unsafe`](src/advanced/unsafe)                         |
| VI. Extend  | [Matrix library in Mojo](https://mojo-lang.com/apply/matrix)                | [`src/apply/matrix`](src/apply/matrix)                               |
|             | [Arbitrary-precision numbers](https://mojo-lang.com/extend/decimo)          | [`src/extend/decimo`](src/extend/decimo)                             |
|             | [Linear algebra](https://mojo-lang.com/extend/linamo)                       | [`src/extend/linamo`](src/extend/linamo)                             |
|             | [Chinese calendar in Mojo](https://mojo-lang.com/extend/chinese-calendar)   | [`src/extend/chinese_calendar`](src/extend/chinese_calendar)         |

When a code block in the book is also a file in this repository, its first line is the path of the file.

## Errors and suggestions

If you find an error in a program or in the book, please open an issue in the [repository of the book](https://github.com/forfudan/MojoMiji).
