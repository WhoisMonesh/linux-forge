# Least-Privilege Journalctl Read-Only Sudoer

User `log-reader` needs passwordless sudo **only** for `/usr/bin/journalctl`. Create `/etc/sudoers.d/log-reader` with mode `0440`.
