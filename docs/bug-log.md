# Engineering Bug Log

## Git SSH Permission Denied (publickey)
- **Problem:** `git push` failed with `Permission denied (publickey)`.
- **Why:** I added my SSH public key to the repo's *Deploy keys* instead of my account's *SSH and GPG keys*.
- **Fix:** Moved the key to `github.com/settings/keys` as an `Authentication Key`.

## systemd Service Fails with status=203/EXEC
- **Problem:** `arch-sys-watch.service` failed immediately on start with `exit-code` (`status=203/EXEC`).
- **Why:** I used a relative path (`./monitor.sh`) in `ExecStart`, which `systemd` cannot locate.
- **Fix:** Changed `ExecStart` to the full absolute path (`/home/bombiarch/.../monitor.sh`) and ran `daemon-reload`.
