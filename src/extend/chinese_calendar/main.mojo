# src/extend/chinese_calendar/main.mojo
"""The command-line interface of the calendar app with Chinese dates."""

from argmojo import Flag, Option, Parsable, Positional

from calendar import Calendar
from labels import ChineseLabel, DayLabel, NoLabel, NumberLabel


struct CalendarArgs(Parsable):
    """The arguments of the calendar app, one field for each."""

    var year: Positional[
        Int,
        help="The year (1583 to 9999)",
        required=True,
        has_range=True,
        range_min=1583,
        range_max=9999,
    ]
    var month: Option[
        Int,
        help="Print one month only (0 for the whole year)",
        default="0",
        has_range=True,
        range_min=0,
        range_max=12,
    ]
    var label: Option[
        String,
        help="The Chinese date below each day",
        choices="none,number,chinese",
        default="none",
    ]
    var monday: Flag[
        short="m", help="Start the week on Monday (default: Sunday)"
    ]
    var layout: Option[
        Int,
        help="Months per row when printing a year",
        choices="1,2",
        default="1",
    ]

    @staticmethod
    def name() -> String:
        return "calendar"

    @staticmethod
    def description() -> String:
        return "Print a calendar, with the Chinese dates if you like."

    @staticmethod
    def version() -> String:
        return "0.2.0"


def draw[L: DayLabel](args: CalendarArgs) raises:
    """Prints the calendar with one kind of label."""
    var month: Optional[Int] = None
    if args.month.value != 0:
        month = args.month.value
    var calendar = Calendar[L](
        args.year.value,
        month=month,
        monday_first=args.monday.value,
        layout=args.layout.value,
    )
    calendar.print()


def main() raises:
    var command = CalendarArgs.to_command()
    command.help_on_no_arguments()
    var args = CalendarArgs.parse_from_command(command^)

    if args.label.value == "chinese":
        draw[ChineseLabel](args)
    elif args.label.value == "number":
        draw[NumberLabel](args)
    else:
        draw[NoLabel](args)
