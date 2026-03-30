# puppy

A simple CLI tool that watches stdin for a regex pattern and runs a command when a match is detected.

## Usage

Pipe input to puppy and specify a regex pattern and a command to execute:

```sh
some-process | puppy -regex "pattern" -command "your-command"
```

### Flags

| Flag | Description |
|------|-------------|
| `-regex` | The regex pattern to match against stdin lines (required) |
| `-command` | The command to run when a match is found (required) |
| `-run-multiple` | Allow the command to run multiple times for multiple matches (default: `false`) |

## Example

Rebuild a project whenever a log line contains "file changed":

```sh
watch-files | puppy -regex "file changed" -command "make build"
```

Monitor `dmesg` for hardware errors and run a recovery script:

```sh
dmesg -w | puppy -regex "(error|fault|panic)" -command "/usr/local/bin/recover.sh"
```

## Building

```sh
go build -o puppy
```

## License

MIT — see [LICENSE](LICENSE) for details.
