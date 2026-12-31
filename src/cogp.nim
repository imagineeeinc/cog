import std/[os, strutils]

proc help() =
  echo """
  ___ ___   __ _ 
 / __/ _ \ / _` |
| (_| (_) | (_| |
 \___\___/ \__, |
           |___/ 

Cog - A systemctl wrapper which adds aliases for common functions

Usage
  cog [alias] [flags] [ARGS TO PASS]

Commands
  +          Start serivce
  -          Stop serivce
  re         Restart service
  en         Enable service
  di         Disable service
  !,info     Service status
  dr         Daemon reload
  h          help

Flags
  -u         Pass --user
  -n         Pass --now for enable and disable
"""

when isMainModule:
  var args: seq[string] = @[]
  if paramCount() > 0:
    for i in 1..paramCount():
      args.add(paramStr(i))
    var command: string = "systemctl"
    if "-u" in args:
      command = command & " --user"
      args.delete(args.find("-u"))
    if "-n" in args:
      command = command & " --now"
      args.delete(args.find("-n"))
    if args.len() == 0:
      help()
      quit(0)
    if args[0] in ["+"]:
      args.delete(0)
      command = command & " start " & args.join(" ")
      echo command
    elif args[0] in ["-"]:
      args.delete(0)
      command = command & " stop " & args.join(" ")
      echo command
    elif args[0] in ["re"]:
      args.delete(0)
      command = command & " restart " & args.join(" ")
      echo command
    elif args[0] in ["en"]:
      args.delete(0)
      command = command & " enable " & args.join(" ")
      echo command
    elif args[0] in ["di"]:
      args.delete(0)
      command = command & " disable " & args.join(" ")
      echo command
    elif args[0] in ["dr"]:
      args.delete(0)
      command = command & " daemon-reload " & args.join(" ")
      echo command
    elif args[0] in ["!", "info"]:
      args.delete(0)
      command = command & " status " & args.join(" ")
      echo command
    elif args[0] in ["h"]:
      help()
    else:
      command = command & args.join(" ")
  else:
    help()

