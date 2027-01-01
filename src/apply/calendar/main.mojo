# src/apply/calendar/main.mojo
"""The command-line interface of the calendar app."""

from argmojo import Argument, Command
from calendar import Calendar


def month_flag[name: StringLiteral](month: String) -> Argument:
    """Returns a flag such as `--jan`, in the group "Month" of the help."""
    return (
        Argument(name, help="Print " + month + " only")
        .long[name]()
        .flag()
        .group["Month"]()
    )


def main() raises:
    var command = Command(
        "calendar",
        "Print the calendar of a year, or of one month of it.",
        version="0.1.0",
    )

    # The year is a positional argument
    command.add_argument(
        Argument("year", help="The year (1583 to 9999)")
        .positional()
        .required()
        .range[1583, 9999]()
    )

    # One flag for each month; at most one of them can be given
    command.add_argument(month_flag["jan"]("January"))
    command.add_argument(month_flag["feb"]("February"))
    command.add_argument(month_flag["mar"]("March"))
    command.add_argument(month_flag["apr"]("April"))
    command.add_argument(month_flag["may"]("May"))
    command.add_argument(month_flag["jun"]("June"))
    command.add_argument(month_flag["jul"]("July"))
    command.add_argument(month_flag["aug"]("August"))
    command.add_argument(month_flag["sep"]("September"))
    command.add_argument(month_flag["oct"]("October"))
    command.add_argument(month_flag["nov"]("November"))
    command.add_argument(month_flag["dec"]("December"))
    var months: List[String] = [
        "jan", "feb", "mar", "apr", "may", "jun",
        "jul", "aug", "sep", "oct", "nov", "dec",
    ]
    command.mutually_exclusive(months.copy())

    # The other options
    command.add_argument(
        Argument("monday", help="Start the week on Monday (default: Sunday)")
        .long["monday"]()
        .short["m"]()
        .flag()
    )
    command.add_argument(
        Argument("layout", help="Months per row when printing a year")
        .long["layout"]()
        .choice["1"]()
        .choice["2"]()
        .default["1"]()
    )
    command.help_on_no_arguments()

    var result = command.parse()

    # Turn the month flag into a number, or None for the whole year
    var month: Optional[Int] = None
    for i, name in enumerate(months):
        if result.get_flag(name):
            month = i + 1

    var calendar = Calendar(
        result.get_int("year"),
        month=month,
        monday_first=result.get_flag("monday"),
        layout=result.get_int("layout"),
    )
    calendar.print()
