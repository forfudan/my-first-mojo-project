# src/apply/calendar/main.mojo
"""The command-line interface of the calendar app."""

from argmojo import Argument, Command
from calendar import Calendar


def month_flag(var argument: Argument) -> Argument:
    """Makes an argument a flag in the group "Month" of the help."""
    return argument^.flag().group["Month"]()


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
    command.add_argument(
        month_flag(Argument("jan", help="Print January only").long["jan"]())
    )
    command.add_argument(
        month_flag(Argument("feb", help="Print February only").long["feb"]())
    )
    command.add_argument(
        month_flag(Argument("mar", help="Print March only").long["mar"]())
    )
    command.add_argument(
        month_flag(Argument("apr", help="Print April only").long["apr"]())
    )
    command.add_argument(
        month_flag(Argument("may", help="Print May only").long["may"]())
    )
    command.add_argument(
        month_flag(Argument("jun", help="Print June only").long["jun"]())
    )
    command.add_argument(
        month_flag(Argument("jul", help="Print July only").long["jul"]())
    )
    command.add_argument(
        month_flag(Argument("aug", help="Print August only").long["aug"]())
    )
    command.add_argument(
        month_flag(Argument("sep", help="Print September only").long["sep"]())
    )
    command.add_argument(
        month_flag(Argument("oct", help="Print October only").long["oct"]())
    )
    command.add_argument(
        month_flag(Argument("nov", help="Print November only").long["nov"]())
    )
    command.add_argument(
        month_flag(Argument("dec", help="Print December only").long["dec"]())
    )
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
