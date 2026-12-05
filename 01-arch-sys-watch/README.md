# 01 - Arch System Watch

A lightweight resource monitor for Arch Linux that logs CPU load, RAM usage percentage, and the top memory-consuming process every 5 seconds.

## Features

* Reads 1-minute CPU load average directly from `/proc/loadavg`.
* Calculates RAM usage percentage and triggers a `[WARNING]` flag at 80% or higher.
* Identifies the process using the most memory via `ps`.
* Runs in the background with auto-restart using a `systemd` user service.

## Usage

Run manually in the terminal:

    chmod +x monitor.sh
    ./monitor.sh

Run as a background service:

    mkdir -p ~/.config/systemd/user
    cp arch-sys-watch.service ~/.config/systemd/user/
    systemctl --user daemon-reload
    systemctl --user enable --now arch-sys-watch

## Sample Output

    [Date: 05/12/2026 - Time: 18:30:05] [OK] CPU: 0.42 | RAM: 3410MB/15842MB (21%) | Top: firefox (11.2%)
