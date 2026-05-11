# loopner – optimize your routine

[![Bash](https://img.shields.io/badge/bash-4.0%2B-blue)](https://www.gnu.org/software/bash/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-1.0.0-green)]()

[![Russian](https://img.shields.io/badge/lang-ru-blue)](README.ru.md)
[![English](https://img.shields.io/badge/lang-en-red)](README.md)

`loopner` (short alias `lpn`) is a command-line utility to run any command multiple times with delays, error handling, and nice statistics. Perfect for load testing, monitoring, repetitive tasks, and learning.

## ✨ Features

- 🔁 Repeat a command a specified number of times
- ⏱️ Delay between runs (supports fractional seconds, e.g., `0.5`)
- 🚦 Choose error behavior: stop or continue (`-k`)
- 🤫 Quiet mode (`-q`) – only the command's own output
- 🗣️ Verbose mode (`-v`) – show per-run timing and status
- 📊 Final summary: successful/failed runs, total time
- 🧩 Supports any command and arguments (including passing options via `--`)
- 🩺 Checks command existence before first run
- 🛑 Graceful handling of Ctrl+C and SIGTERM
- 🔗 Two names in the system: `loopner` and short `lpn`

## 🚀 Usage

loopner [OPTIONS] [--] <command> [args...]


(you can use `lpn` instead of `loopner`)

## Options

| Option     | Long version      | Description                                      |
|------------|-------------------|--------------------------------------------------|
| `-n N`     | `--count N`       | Number of repetitions (default 1)                |
| `-d SEC`   | `--delay SEC`     | Delay between runs in seconds (default 0)        |
| `-k`       | `--keep-going`    | Continue on error (otherwise stop)               |
| `-q`       | `--quiet`         | Only command output, no helper messages          |
| `-v`       | `--verbose`       | Detailed output (timing, status)                 |
| `-h`       | `--help`          | Show help                                        |
| `--`       | —                 | Separator: everything after is the command       |

## 📝 Examples

```bash
# Run ls -la 5 times
loopner -n 5 ls -la

# Using short name lpn, 3 pings with 1 second delay
lpn -n 3 -d 1 -- ping -c 1 google.com

# Continue even on errors (2 runs, will exit with code 2)
lpn -k -n 2 false

# Quiet mode – only command output
loopner -q -n 100 -- curl -s https://api.ipify.org

# Verbose mode with execution time
loopner -v -n 4 -- sleep 0.5
```

## 📊 Exit codes

| Code    | Meaning                               |
|---------|---------------------------------------|
| 0       | All runs succeeded                    |
| 1…254   | Number of failed runs (if -k is used) |
| 127     | Command not found                     |
| 130     | Interrupted by user (Ctrl+C)          |
| 143     | Terminated by SIGTERM                 |

## 🛠️ Requirements

- bash 4.0 or higher
- bc (floating-point calculations) – usually preinstalled
- getopt (enhanced version, part of util-linux)

Check availability:
```bash
which getopt bc
```
## 📦 Installation

### Method 1 – install.sh (recommended)

```bash
git clone https://github.com/nesgen/loopner.git
cd loopner
chmod +x install.sh
sudo ./install.sh
```

### Method 2 – Makefile
```bash
git clone https://github.com/nesgen/loopner.git
cd loopner
sudo make install
```

### Method 3 – curl
```bash
sudo curl -L https://raw.githubusercontent.com/nesgen/loopner/main/loopner -o /usr/local/bin/loopner && \
sudo chmod +x /usr/local/bin/loopner && \
sudo ln -s /usr/local/bin/loopner /usr/local/bin/lpn
```
### Uninstallation
```bash
sudo make uninstall   # if installed via Makefile

# or manually:
sudo rm /usr/local/bin/loopner /usr/local/bin/lpn
```
## 🤝 Contributing

Issues and pull requests are welcome!
Please open an issue first to discuss any major changes.
