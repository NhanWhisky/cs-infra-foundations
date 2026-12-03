# Engineering Bug Log

## [Day 1] Git SSH Permission Denied (publickey)
- **Symptom:** `git@github.com: Permission denied (publickey)` when pushing to GitHub.
- **Root Cause:** Added the public key to the repository's *Deploy keys* instead of the account's global *SSH and GPG keys*.
- **Fix:** Added `~/.ssh/id_ed25519.pub` under `[github.com/settings/keys](https://github.com/settings/keys)` as an `Authentication Key`.
