# Least-Privilege TLS Rotation Sudoer

User `tls-renew` needs passwordless sudo **only** for `/usr/bin/openssl`. Create `/etc/sudoers.d/tls-renew` with mode `0440`.
