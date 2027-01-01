# src/apply/calendar/main_declarative.mojo
"""The command-line interface of the calendar app, with the declarative API."""

from argmojo import Parsable, Flag, Option, Positional
from calendar import Calendar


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
    var jan: Flag[help="Print January only", group="Month"]
    var feb: Flag[help="Print February only", group="Month"]
    var mar: Flag[help="Print March only", group="Month"]
    var apr: Flag[help="Print April only", group="Month"]
    var may: Flag[help="Print May only", group="Month"]
    var jun: Flag[help="Print June only", group="Month"]
    var jul: Flag[help="Print July only", group="Month"]
    var aug: Flag[help="Print August only", group="Month"]
    var sep: Flag[help="Print September only", group="Month"]
    var oct: Flag[help="Print October only", group="Month"]
    var nov: Flag[help="Print November only", group="Month"]
    var dec: Flag[help="Print December only", group="Month"]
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
        return "Print the calendar of a year, or of one month of it."

    @staticmethod
    def version() -> String:
        return "0.1.0"


def main() raises:
    # Two settings that a struct cannot express go on the command
    var command = CalendarArgs.to_command()
    command.mutually_exclusive([
        "jan", "feb", "mar", "apr", "may", "jun",
        "jul", "aug", "sep", "oct", "nov", "dec",
    ])
    command.help_on_no_arguments()
    var args = CalendarArgs.parse_from_command(command^)

    # Turn the month flags into a number, or None for the whole year
    var month: Optional[Int] = None
    if args.jan:
        month = 1
    if args.feb:
        month = 2
    if args.mar:
        month = 3
    if args.apr:
        month = 4
    if args.may:
        month = 5
    if args.jun:
        month = 6
    if args.jul:
        month = 7
    if args.aug:
        month = 8
    if args.sep:
        month = 9
    if args.oct:
        month = 10
    if args.nov:
        month = 11
    if args.dec:
        month = 12

    var calendar = Calendar(
        args.year.value,
        month=month,
        monday_first=args.monday.value,
        layout=args.layout.value,
    )
    calendar.print()
