# Least-Privilege Backup Archive Sudoer

User `backup-mgr` needs passwordless sudo **only** for `/usr/bin/tar`. Create `/etc/sudoers.d/backup-mgr` with mode `0440`.
