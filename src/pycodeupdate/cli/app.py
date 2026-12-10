import typer

from pycodeupdate import __version__
from pycodeupdate.cli.options import VersionOption

app = typer.Typer(
    name="pycodeupdate",
    no_args_is_help=True,
)


@app.callback(invoke_without_command=True)
def main(
    version: VersionOption = False,
) -> None:
    if version:
        typer.echo(f"PyCodeUpdate {__version__}")
        raise typer.Exit()
