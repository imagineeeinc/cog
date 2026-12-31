# Cog

A systemctl wrapper which adds aliases for common functions.

Inspired by [imagineeeinc/superdnf](https://github.com/imagineeeinc/superdnf) & [KDesp73/xbps](https://github.com/KDesp73/xbps).

## Features

- Shorter aliases for common functions in systemctl
- Still pass arguments to systemctl
- Fast and efficient Nim based parser

## Usage

```plain
Commands
  +          Start serivce
  -          Stop serivce
  re         Restart service
  en         Enable service
  di         Disable service
  !,info     Service status
  dr         Daemon reload

Flags
  -u         Pass --user
  -n         Pass --now for enable and disable
```

## Example

```bash
cog + auditd           # Start service
cog - -u mpd           # Stop user serivce
cog en -n i2pd         # Enable service now
cog di -u ssh-agent    # Disable user service
cog ! nginx            # See service status
```

## Install

You need the [Nim](https://nim-lang.org) compiler to be installed to compile the program.

```bash
git clone https://github.com/imagineeeinc/cog
cd cog
nimble build -d:release
sudo ./install.sh
```

Or find pre-compiled binaries in the release tab and drop them into the root of the cloned repo and run `sudo ./install.sh`.

## License

This project is under [MIT License](./LICENSE)
