# src/extend/chinese_calendar/calendar.mojo
"""The `Calendar` type, which draws a year or a month."""

from labels import DayLabel, NoLabel
from month import Month, INNER_WIDTH


struct Calendar[L: DayLabel = NoLabel]:
    """The settings of a calendar, and the code that draws it."""

    var year: Int
    var month: Optional[Int]  # None means the whole year
    var monday_first: Bool
    var layout: Int  # months per row: 1 or 2

    def __init__(
        out self,
        year: Int,
        month: Optional[Int] = None,
        monday_first: Bool = False,
        layout: Int = 1,
    ) raises:
        if year < 1583:
            raise Error("The year must be 1583 or later.")
        if month and not (1 <= month.value() <= 12):
            raise Error("The month must be between 1 and 12.")
        if layout != 1 and layout != 2:
            raise Error("The layout must be 1 or 2.")
        self.year = year
        self.month = month
        self.monday_first = monday_first
        self.layout = layout

    def lines(self) raises -> List[String]:
        """Returns the lines of the calendar, with a title at the top."""
        # The title is centered over one box, or over a row of boxes
        var width = INNER_WIDTH + 2
        if not self.month:
            width = width * self.layout + 2 * (self.layout - 1)
        var title = "Calendar of " + String(self.year)
        var lines = List[String]()
        lines.append(" " * ((width - title.byte_length()) // 2) + title)

        if self.month:
            var month = Month(self.year, self.month.value())
            lines.extend(month.lines[Self.L](self.monday_first))
            return lines^

        for first in range(1, 13, self.layout):
            # Draw the months of this row, and join their lines one by one
            var boxes = List[List[String]]()
            for m in range(first, first + self.layout):
                var month = Month(self.year, m)
                boxes.append(month.lines[Self.L](self.monday_first))
            for i in range(len(boxes[0])):
                var line = boxes[0][i]
                for b in range(1, len(boxes)):
                    line += "  " + boxes[b][i]
                lines.append(line)
        return lines^

    def print(self) raises:
        """Prints the calendar."""
        for line in self.lines():
            print(line)
