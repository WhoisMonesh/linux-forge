# Least-Privilege Docker Runtime Sudoer

User `container-op` needs passwordless sudo **only** for `/usr/bin/docker`. Create `/etc/sudoers.d/container-op` with mode `0440`.
