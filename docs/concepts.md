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
