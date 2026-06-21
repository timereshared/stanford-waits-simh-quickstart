# Stanford WAITS on DEC PDP-10 simh quickstart

<p align="center">
    <a href="etc/waits-simh.png">
        <img src="etc/waits-simh.png" alt="Screenshot of a WAITS session" width="1280">
    </a>
</p>

This repo provided a quick way to run the
[WAITS](https://timereshared.com/stanford-waits/) operating system for
the DEC PDP-10 from the Stanford AI Lab as of 1974 on the simh
emulator. It is a small wrapper around

* The simh PDP-10 KA emulator by
[Richard Cornwell](https://github.com/rcornwell/sims), using
the [open-simh](https://github.com/open-simh/simh) build.
* The pre-built WAITS disk images from Lars Brinkhoff's
[sailing-on-arpanet](https://github.com/larsbrinkhoff/sailing-on-arpanet),
which were derived from Richard Cornwell's [disk
images](https://sky-visions.com/dec/waits.shtml), which were derived
from Bruce Guenther Baumgart's [saildart](https://www.saildart.org/)
archive.

## Install required software

You will need a Unix-like environment capable of running a shell, git,
make, a C compiler and bunzip2.

In order to support the graphical displays used by WAITS you should
also install the SDL2 library before you start.

* Debian: `apt install libsdl2-dev`
* Red Hat: `dnf install SDL2-devel`
* Arch: `pacman -S sdl2`
* MacOS: `brew install sdl2`
* From source: [libsdl.org](https://www.libsdl.org/)

Optional: the `telnet` command line program or a GUI telnet client.

## Build the system

Type `./build.sh`. This will:

* Clone the open-simh repo under `packages/`
* Build the open-simh `pdp10-ka` binary
* Fetch the disk kit from sailing-on-arpanet
* Install some missing system files into the disk image

This will take around 2-3 minutes and will only need to be done once.
The virtual disks are stored in `disks/` and take up about 580MB of
space.

## Start WAITS

Type `./run.sh`. An III display terminal window will pop up, and the
system will boot, showing the below on the main terminal window.

```
Stanford 6.17/K 08-16-74

CTY	SYSTEM LOADED ON (date, time)
```

If you see repeated messages like `DKB LOST PIA` then simh is missing
SDL video support; see the *Install Required Software* section above.

Try logging in on either the console or the III by typing `L 1,REG`
and running some commands at the `.` prompt  like `dir` or `help`.

There is also a remote terminal connection available by telnet. Using
a telnet client, connect to port 1974 (eg via `telnet 0 1974`). By
default this only allows guest logins, so once you are connected type
`l net,gue`

The above screenshot shows the system running, with:

* the console in yellow, running a `dir` command
* a remote  terminal in white, running the `who` command
* the III display in green, running the hypno demo (type `R HYPNO`)

See [my blog](https://timereshared.com/waits-quick-tour-simh/) for more
information about using WAITS.

## Finishing your session

Type `k` on any logged in sessions to logout.

There is no procedure to shut down the operating system. Just
switch over to the main simh window, press Control-E and type `q`.

You can restart with `./run.sh` as needed.

To discard all local changes you make to your installation and start
anew from a fresh image, run `./build.sh` again.

## License

3-clause new BSD; see LICENSE file.

This excludes the items cloned/downloaded at runtime under `packages/`
which have their own licenses.
