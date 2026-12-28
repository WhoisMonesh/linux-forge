# Least-Privilege UFW Firewall Sudoer

User `fw-operator` needs passwordless sudo **only** for `/usr/sbin/ufw`. Create `/etc/sudoers.d/fw-operator` with mode `0440`.
