<p align="center">
  <img src="docs/lid-awake-hero.jpg" alt="A closed MacBook still running in the dark" width="100%">
</p>

# lid-awake

Keep your Mac running with the lid closed.

Closing a MacBook lid normally puts it to sleep. That stops long builds, downloads, and AI agent sessions. `lid-awake` flips the one macOS flag that actually blocks lid-close sleep.

`caffeinate` and apps built on it (KeepingYouAwake and similar) cannot do this. They only prevent idle sleep while the lid is open.

Tested on a MacBook Pro M4 Pro running macOS 26.1.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/kradyy/lid-awake/main/install.sh | bash
```

Or clone it:

```bash
git clone https://github.com/kradyy/lid-awake.git
cd lid-awake
./install.sh
```

macOS will ask for your password once. That adds a sudoers rule for **only** these two commands:

```text
pmset -a disablesleep 1
pmset -a disablesleep 0
```

## Usage

```bash
lid-awake          # status
lid-awake on       # stay awake until you turn it off
lid-awake 2h       # stay awake for 2 hours, then sleep normally again
lid-awake 30m      # same, 30 minutes
lid-awake off      # restore normal lid-close sleep
```

## Why this works

Lid close is a hardware event. macOS sends it to `IOPMrootDomain`, which sleeps the machine even if something is holding a `caffeinate` assertion.

`sudo pmset -a disablesleep 1` sets the kernel `SleepDisabled` flag. That flag is honored on lid close. `lid-awake` is a small wrapper around that flag, with a timer so you do not leave it on.

## Safety

- Plug in for long or heavy work. A closed lid traps heat.
- Do not leave it on overnight. If you used `lid-awake on` with no timer, run `lid-awake off` when you are done.
- Timed sessions (`lid-awake 2h`) restore normal sleep automatically.
- Uninstall anytime with `./uninstall.sh` or `lid-awake uninstall`.

This is not an Apple-supported clamshell mode. Official lid-closed use is still: power adapter plus an external display.

## Uninstall

```bash
./uninstall.sh
```

That restores normal sleep, removes the sudoers rule, and deletes `~/.local/bin/lid-awake`.
