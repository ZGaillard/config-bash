# Command style

## Options and defaults

- All commands must implement common options from `_core`.
- Always call `__cmd_init` and exit early when `__CMD_EARLY_EXIT=1`.
- -q/--quiet sets verbosity to 0 and disables printing.
- -v/--verbose supports levels 0-3.
- -l/--log [file] logs to ./logs in the current directory.
- -p/--print prints even when logging is enabled.
- --definition and --def print the command definition.

## Output

- Use __info/__warn/__error/__ok for status messages.
- Use __out or __out_from for data output.
- Avoid direct echo/printf for user-facing output.

## Logging

- When --log is used, output goes to ./logs.
- If no file name is provided, a timestamped file is created.
- If --print is not set, output is logged only.
