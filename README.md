# pi-dots

Personal dotfiles, scripts, and crontabs for Raspberry Pis and Linux servers.

## Machines

| Host | OS | Tailscale IP | Notes |
|---|---|---|---|
| condor | Ubuntu 24.04 | 100.96.220.86 | IONOS VPS — jump host |
| buzon | Raspbian 11 (bullseye) | 100.74.86.90 | Home automation (Homebridge) |
| b29 | Raspbian 10 (buster) | — | General purpose / desktop Pi |
| dynamo | Raspbian 11 (bullseye) | 100.64.35.119 | Temp sensor / monitoring (formerly tempgauge1) |

## Deploy on a new machine

```bash
cd ~
git clone https://github.com/stumpjumper/pi-dots.git
cd pi-dots
bash install.sh
```

`install.sh` will:
- Symlink `~/.emacs` → `pi-dots/.emacs_simple`
- Symlink `~/.bash_aliases` → `pi-dots/.bash_aliases_simple`
- Copy `.gitconfig.template` → `~/.gitconfig` (if no gitconfig exists yet)
- Symlink `~/bin/git_commit` → `pi-dots/bin/git_commit.py`

Existing `.emacs` and `.bash_aliases` files are backed up with `.orig` suffix before symlinking.

## Contents

| File/Dir | Purpose |
|---|---|
| `.emacs_simple` | Emacs config — keybindings, search, display settings |
| `.bash_aliases_simple` | Bash aliases and shell functions |
| `.gitconfig.template` | Git config template — copy and fill in name/email |
| `bin/git_commit.py` | Helper script for git commits |
| `bin/get_temps` | Read CPU/GPU temps on Pi |
| `bin/dynu_update.sh` | Update dynamic DNS (dynu.com) |
| `cron_files/` | Reference crontabs per machine (not auto-applied) |

## Crontabs

`cron_files/` contains reference crontabs for each machine.
To apply: `crontab cron_files/pi_at_<hostname>.crontab`

## Deployment status

| Host | User | `.emacs` | `.bash_aliases` |
|---|---|---|---|
| condor | aal | ✅ | ✅ |
| buzon | aal | ✅ | ✅ |
| b29 | aal | ✅ | ✅ |
| b29 | pi | ✅ | ✅ |
| dynamo | aal | ✅ | ✅ |
