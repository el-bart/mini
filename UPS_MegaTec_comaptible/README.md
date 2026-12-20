# UPS: MegaTec-compatible

using compatible interface, doing some basic UPS I/O.

## manual usage
```
picocom -b 2400 -d 8 -p n -s 1 --imap crcrlf /dev/ttyUSB0
```
commands:
* `Q1` - query status
* `Q` - toggle better on/off
