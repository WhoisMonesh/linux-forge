# Least-Privilege Package Patching Sudoer

User `pkg-updater` needs passwordless sudo **only** for `/usr/bin/apt`. Create `/etc/sudoers.d/pkg-updater` with mode `0440`.
