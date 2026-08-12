Audio language localizer
========================

This repository contains a program that plays spoken sentences, and their temporally reversed versions, on a fixed onset schedule started by the scanner trigger, while the participant fixates and listens. (This is a so-called "language localizer". The provided stimuli are in French, but the wav files, and the timing schedule, can be modified).

## Binaries

Executables are available for several platforms in [Releases](https://github.com/chrplr/Language-Localizer-French-audio/releases).

These executables are not code-signed, so both macOS and Windows will probably get in the way on the first run. This does not mean anything is wrong with the program: an unsigned, newly published executable is simply something neither system has seen before. You must authorize the program.

- **macOS.** To fix Gatekeeper refusing to launch the program, see [this note about unsigned macOS apps](https://chrplr.github.io/note-about-macos-unsigned-apps/).
- **Windows.** Defender SmartScreen shows a blue "Windows protected your PC" box, and Defender Antivirus may, more rarely, quarantine the file as a trojan — a well-documented false positive on Go-compiled binaries. See [this note about unsigned Windows apps](https://chrplr.github.io/note-about-windows-unsigned-apps/).

If you would rather not be annoyed by all this, you can instead build the program yourself with the instructions below: a locally compiled executable does not trigger gatekeepers.

## Running from source

To compile and run the program from the source code, you need two things installed:

- the [Go programming language](http://go.dev) (check out the instructions at <https://chrplr.github.io/goxpyriment/Installation/>);
- [git](https://git-scm.com/downloads), to download the source code.

Those are the only prerequisites: Go fetches all the libraries it needs on its own, and SDL3 is embedded in the binary, so there is nothing else to install.

First, get the source code and enter the folder it creates:

    git clone https://github.com/chrplr/Language-Localizer-French-audio.git
    cd Language-Localizer-French-audio

(If you would rather not install git, you can instead download the source from the [project page](https://github.com/chrplr/Language-Localizer-French-audio) with the green **Code** button → **Download ZIP**, and unzip it. Using git is preferable, as it lets you get later updates with a simple `git pull`.)

Then build a local executable with the provided script:

    bash build.sh        # Linux, macOS, or Git Bash on Windows

or, on Windows, simply double-click `build.bat`.

Both scripts just run `go build .` with a few convenience options, and produce a `Language-Localizer` executable (`Language-Localizer.exe` on Windows) in the current folder. Launch it with:

    ./Language-Localizer -s 1 list.csv        # subject 1
    ./Language-Localizer -w -s 1 list.csv     # windowed mode, for testing

Alternatively, you can compile and run in a single step, without producing an executable:

    go run .  -s 1 list.csv


## schedule and stimuli

The presentation of the stimuli is controlled by the `.csv` file passed as argument on the command line

```
$ head list.csv

subj,ntrial,nbloc,langue,sent_dur,fname,sent_onset
1,1,1,french,1948,localizer_01A.wav,4000
1,2,1,french,2516,localizer_01B.wav,6448
1,3,1,french,1640,localizer_01C.wav,9464
1,4,2,control,2358,localizer_r_02A.wav,17104
1,5,2,control,3094,localizer_r_02B.wav,19962
1,6,2,control,2139,localizer_r_02C.wav,23556
1,7,3,french,2292,localizer_03A.wav,31695
...
```

The schedule or presentation is driven by the `sent_onset` column (in ms).

If you want to use different stimuli, you just need to replace the wav files by yours in the `sound_files` folder, edit the `list.csv` file, and rebuild the program with `go build .`


## Licence

(c) Christophe Pallier 2026

Two different licences apply:

* **Code** (`main.go`, the build scripts, `list.csv`): [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).
  See [LICENSE](LICENSE) and [NOTICE](NOTICE).

* **Audio stimuli** (the `.wav` files in [`sound_files/`](sound_files/)):
  [Creative Commons Attribution-ShareAlike 4.0 (CC BY-SA 4.0)](https://creativecommons.org/licenses/by-sa/4.0/).

Note that the WAV files are compiled into the executable with `//go:embed`,
so a binary built from this repository carries the CC BY-SA 4.0 stimuli as
well as the Apache-2.0 code. Embedding the unmodified audio is an
aggregation and does not place the source code under CC BY-SA; the
ShareAlike term applies if you modify the audio and redistribute it.
