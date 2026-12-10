from typing import Annotated

from typer import Option

VersionOption = Annotated[
    bool,
    Option(
        "--version",
        help="Display the current version of PyCodeUpdate.",
    ),
]
