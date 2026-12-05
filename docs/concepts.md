## `chmod +x` (Giving permission and allowing file to be executed)
On Linux , a new file looks like a **blank paper** (only read or write on it) , operating systems don't consider it as a software. `chmod +x` (change mode : `chmod` , allow to execute :`+x` ) is **giving permission and allowing** the file to run like an executable program instead of a normal text file.
## File `/proc/loadavg` ( CPU Status Board)

`/proc` directory doesn't have real files on hardware , there're only virtual files on RAM because Linux Kernel made to report  hardware status in real time.  Opening `/proc/loadavg` is like looking at a CPU overload dashboard: **the first 3 numbers show the average number of jobs waiting in queue for the CPU over the last 1, 5, and 15 minutes.**
##  The `.gitignore` File and the `*.log` Rule (Filtering Trash Before Saving Code)

GitHub is meant for storing the "blueprint" (source code), not the "sawdust" generated during execution. The `system.log` file automatically writes new data on your machine every 5 seconds; pushing it to GitHub would clutter your code history. **Adding `*.log` to `.gitignore` tells Git to automatically ignore all files ending in `.log` whenever you package your code.**


## Customizing the `date` Command

```bash
date "+Date: %d/%m/%Y - Time: %H:%M:%S"
```

`date` is the command to check what date and time it is. Here, I use string formatting to personalize the output of the `date` command:

* **`+` sign:** Tells the computer right at the start that we want to customize the output with our own style.
* **Format specifiers (`%`):** We put letters like `d`, `m`, `Y`, etc. right behind `%` to automatically get the current date and time:
  * `%d`: Day
  * `%m`: Month
  * `%Y`: Year
  * `%H`: Hour
  * `%M`: Minute
  * `%S`: Second
* **Static text:** The regular text inside `" "` (like `Date:` and `- Time:`) stays static and does not change whenever we run the `date` command.

## Running Scripts in the Background with `systemd`

Instead of keeping a terminal window open and running `./monitor.sh` manually every time I turn on my laptop, I use `systemd` to run it in the background. You can think of `systemd` as a **24/7 manager** inside Linux that watches over background programs and brings them back to life if they crash.

* **The `.service` file:** This is the instruction sheet I give to `systemd`. It has three main parts:
  * `[Unit]`: A short note describing what this background task does.
  * `[Service]`: Tells Linux which script to run (`ExecStart`), to automatically restart it if it stops or gets killed (`Restart=always`), and to wait 3 seconds before restarting (`RestartSec=3`).
  * `[Install]`: Tells the system to start this service automatically whenever I log in.
* **Absolute Paths (`/`):** Unlike my terminal, `systemd` does not know which folder I am currently standing in. That is why `./monitor.sh` fails—I have to give it the full path starting from the root folder (`/home/bombiarch/...`).
* **`daemon-reload`:** Every time I edit a `.service` file, I have to run `systemctl --user daemon-reload` so `systemd` refreshes its memory and reads the updated instructions.

## Integer Math, Conditions, and Process Tracking in Bash

* **Integer Math `$(( ... ))`:** Bash treats everything as plain text by default. Wrapping numbers inside `$(( ... ))` tells Bash to do math. Since Bash only handles whole numbers (no decimals), I multiply `MEM_USED` by `100` before dividing by `MEM_TOTAL` so the percentage does not round down to `0`.
* **If-Else Checks (`if [ ... ]`):** To make the script smart enough to warn me, I compare `MEM_PCT` against `80` using `-ge` (greater than or equal). If it hits the limit, the label switches from `OK` to `WARNING`.
* **Finding the Heaviest App (`ps`):** `ps -eo comm,%mem --sort=-%mem` lists every running program with just its name (`comm`) and RAM share (`%mem`), sorted from highest to lowest (`-`). `awk 'NR==2'` grabs the second line because the first line is just the column header.
