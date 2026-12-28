# Least-Privilege DNS Diagnostics Sudoer

User `dns-mgr` needs passwordless sudo **only** for `/usr/bin/dig`. Create `/etc/sudoers.d/dns-mgr` with mode `0440`.
