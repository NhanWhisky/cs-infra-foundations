# 01 - Arch System Watch

A lightweight resource monitor for Arch Linux that logs 1-minute CPU load average and RAM usage every 5 seconds.

## Usage
```bash
chmod +x monitor.sh
./monitor.sh
cat << 'EOF' >> docs/bug-log.md
## [Day 1] Git SSH Permission Denied (publickey)
- **Symptom:** `git@github.com: Permission denied (publickey)` when pushing to GitHub.
- **Root Cause:** Added the public key to the repository's *Deploy keys* instead of the account's global *SSH and GPG keys*.
- **Fix:** Added `~/.ssh/id_ed25519.pub` under `github.com/settings/keys` as an `Authentication Key`.
