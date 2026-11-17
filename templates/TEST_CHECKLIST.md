# Manual test checklist

<!-- Only for projects that need checks unit tests cannot cover: a real device, hardware, an installer, a
deployment, a reboot. Delete this file when none apply. Delete these comments and the examples once filled. -->

## Purpose

<What these tests cover that unit tests cannot, in one or two sentences, and on which real target they run.>

> Example: these checks cover what the fake file system in the unit tests cannot: a real disk that fills up, a
> service restart and the installed package.

## Where results go

- Record each run in `PROGRESS.md`: pass or fail per ID, plus a note for anything surprising.
- An item that does not apply on the test target is recorded as N/A with the reason.

## Useful commands

<Commands that make the checks faster or show internal state. One per line, with what it shows.>

- Service log: `journalctl -u <service> -n 100`
- Memory of the running process: `ps -o rss= -p <pid>`
- Fill the disk for the full-disk check: `fallocate -l <size> filler.bin`

## Test data

<What the tester needs ready before starting: accounts, sample files, two machines.>

## A. <Area, for example Startup and shutdown>

| ID | Steps | Expected |
|---|---|---|
| T-01 | Fresh install. Start the service. | Running. No error in the log. |
| T-02 | Start it with a corrupt data file. | Refuses to start. The error names the file. The file is unchanged. |
| T-03 | Stop it while a request is in flight. | The request finishes or fails cleanly. No partial file on disk. |

## B. <Area, for example Recovery>

| ID | Steps | Expected |
|---|---|---|
| T-04 | Kill the process. Start it again. | Data from before the kill is intact. |
| T-05 | Fill the disk, then save. | The save fails with a message. The old data is intact. |
