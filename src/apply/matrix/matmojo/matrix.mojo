# src/apply/matrix/matmojo/matrix.mojo
"""The `Matrix` type, and the `MatrixView` type that borrows its elements."""


def check_index(i: Int, j: Int, nrows: Int, ncols: Int) raises:
    """Raises an error if row `i` or column `j` is out of range."""
    if not (0 <= i < nrows and 0 <= j < ncols):
        raise Error(
            "Index (", i, ", ", j, ") is out of range for a ",
            nrows, "x", ncols, " matrix."
        )


struct Matrix[dtype: DType = DType.float64](Copyable, Writable):
    """A matrix that owns its elements, stored in row-major order."""

    var _data: List[Scalar[Self.dtype]]
    var _nrows: Int
    var _ncols: Int

    # ===--- Construct a matrix ---=== #

    def __init__(
        out self,
        nrows: Int,
        ncols: Int,
        fill: Scalar[Self.dtype] = Scalar[Self.dtype](0),
    ):
        """Creates a matrix of the given shape, with every element `fill`."""
        self._data = List[Scalar[Self.dtype]](length=nrows * ncols, fill=fill)
        self._nrows = nrows
        self._ncols = ncols

    def __init__(out self, rows: List[List[Scalar[Self.dtype]]]) raises:
        """Creates a matrix from rows, e.g., `[[1.0, 2.0], [3.0, 4.0]]`."""
        self._nrows = len(rows)
        self._ncols = len(rows[0]) if len(rows) > 0 else 0
        self._data = List[Scalar[Self.dtype]](
            capacity=self._nrows * self._ncols
        )
        for row in rows:
            if len(row) != self._ncols:
                raise Error("All rows must have the same length.")
            for value in row:
                self._data.append(value)

    # ===--- Shape ---=== #

    def nrows(self) -> Int:
        """Returns the number of rows."""
        return self._nrows

    def ncols(self) -> Int:
        """Returns the number of columns."""
        return self._ncols

    # ===--- Read and write elements ---=== #

    def __getitem__(self, i: Int, j: Int) raises -> Scalar[Self.dtype]:
        """Returns the element at row `i` and column `j`, e.g., `a[0, 1]`."""
        check_index(i, j, self._nrows, self._ncols)
        return self._data[i * self._ncols + j]

    def __setitem__(mut self, i: Int, j: Int, value: Scalar[Self.dtype]) raises:
        """Sets the element at row `i` and column `j`, e.g., `a[0, 1] = 2.0`.
        """
        check_index(i, j, self._nrows, self._ncols)
        self._data[i * self._ncols + j] = value

    # ===--- Arithmetic ---=== #

    def __add__(self, other: Self) raises -> Self:
        """Adds two matrices element by element, e.g., `a + b`."""
        self._check_same_shape(other)
        var result = Self(self._nrows, self._ncols)
        for k in range(len(self._data)):
            result._data[k] = self._data[k] + other._data[k]
        return result^

    def __sub__(self, other: Self) raises -> Self:
        """Subtracts two matrices element by element, e.g., `a - b`."""
        self._check_same_shape(other)
        var result = Self(self._nrows, self._ncols)
        for k in range(len(self._data)):
            result._data[k] = self._data[k] - other._data[k]
        return result^

    def __mul__(self, scalar: Scalar[Self.dtype]) -> Self:
        """Multiplies every element by a scalar, e.g., `a * 2.0`."""
        var result = Self(self._nrows, self._ncols)
        for k in range(len(self._data)):
            result._data[k] = self._data[k] * scalar
        return result^

    def __rmul__(self, scalar: Scalar[Self.dtype]) -> Self:
        """Multiplies every element by a scalar, e.g., `2.0 * a`."""
        return self * scalar

    def __matmul__(self, other: Self) raises -> Self:
        """Multiplies two matrices, e.g., `a @ b`."""
        return self @ other.view()

    def __matmul__[
        origin: ImmOrigin, //
    ](self, other: MatrixView[Self.dtype, origin]) raises -> Self:
        """Multiplies a matrix by a view, e.g., `a @ a.transpose()`."""
        if self._ncols != other.nrows():
            raise Error(
                "Cannot multiply a ", self._nrows, "x", self._ncols,
                " matrix by a ", other.nrows(), "x", other.ncols(), " matrix."
            )
        var result = Self(self._nrows, other.ncols())
        for i in range(self._nrows):
            for k in range(self._ncols):
                var a = self._data[i * self._ncols + k]
                # Go along row k of `other` and row i of `result`
                for j in range(other.ncols()):
                    result._data[i * result._ncols + j] += a * other._get(k, j)
        return result^

    def _check_same_shape(self, other: Self) raises:
        if self._nrows != other._nrows or self._ncols != other._ncols:
            raise Error("The two matrices must have the same shape.")

    # ===--- Views ---=== #

    def view(self) -> MatrixView[Self.dtype, origin_of(self._data[0])]:
        """Returns a view of the whole matrix."""
        return MatrixView(
            Span(self._data),
            nrows=self._nrows,
            ncols=self._ncols,
            strides=(self._ncols, 1),
            offset=0,
        )

    def __getitem__(
        ref self, rows: Slice, cols: Slice
    ) -> MatrixView[Self.dtype, origin_of(self._data[0])]:
        """Returns a view of some rows and columns, e.g., `a[0:2, 1:3]`."""
        # `ref self` makes `a[0:2, 1:3].to_matrix()` work, see the chapter
        var row_start, row_end, row_step = rows.indices(self._nrows)
        var col_start, col_end, col_step = cols.indices(self._ncols)
        return MatrixView(
            Span(self._data),
            nrows=len(range(row_start, row_end, row_step)),
            ncols=len(range(col_start, col_end, col_step)),
            strides=(self._ncols * row_step, col_step),
            offset=row_start * self._ncols + col_start,
        )

    def transpose(self) -> MatrixView[Self.dtype, origin_of(self._data[0])]:
        """Returns a view in which the rows and the columns are swapped."""
        return MatrixView(
            Span(self._data),
            nrows=self._ncols,
            ncols=self._nrows,
            strides=(1, self._ncols),
            offset=0,
        )

    # ===--- Print ---=== #

    def write_to(self, mut writer: Some[Writer]):
        self.view().write_to(writer)


struct MatrixView[dtype: DType, origin: ImmOrigin](Writable):
    """A read-only view of the elements of a `Matrix`, which it does not own.
    """

    var _data: Span[Scalar[Self.dtype], Self.origin]
    var _nrows: Int
    var _ncols: Int
    var _strides: Tuple[Int, Int]
    var _offset: Int

    def __init__(
        out self,
        data: Span[Scalar[Self.dtype], Self.origin],
        *,
        nrows: Int,
        ncols: Int,
        strides: Tuple[Int, Int],
        offset: Int,
    ):
        self._data = data
        self._nrows = nrows
        self._ncols = ncols
        self._strides = strides
        self._offset = offset

    def nrows(self) -> Int:
        """Returns the number of rows."""
        return self._nrows

    def ncols(self) -> Int:
        """Returns the number of columns."""
        return self._ncols

    def strides(self) -> Tuple[Int, Int]:
        """Returns how many elements apart the next row and the next column
        are."""
        return self._strides

    def offset(self) -> Int:
        """Returns the position of the first element of the view."""
        return self._offset

    def __getitem__(self, i: Int, j: Int) raises -> Scalar[Self.dtype]:
        """Returns the element at row `i` and column `j` of the view."""
        check_index(i, j, self._nrows, self._ncols)
        return self._get(i, j)

    def _get(self, i: Int, j: Int) -> Scalar[Self.dtype]:
        """Returns an element, without checking the indices."""
        var position = (
            self._offset + i * self._strides[0] + j * self._strides[1]
        )
        return self._data[position]

    def to_matrix(self) -> Matrix[Self.dtype]:
        """Copies the elements of the view into a new matrix."""
        var result = Matrix[Self.dtype](self._nrows, self._ncols)
        for i in range(self._nrows):
            for j in range(self._ncols):
                result._data[i * self._ncols + j] = self._get(i, j)
        return result^

    def write_to(self, mut writer: Some[Writer]):
        writer.write("[")
        for i in range(self._nrows):
            if i > 0:
                writer.write(",\n ")
            writer.write("[")
            for j in range(self._ncols):
                if j > 0:
                    writer.write(", ")
                writer.write(self._get(i, j))
            writer.write("]")
        writer.write("]")
