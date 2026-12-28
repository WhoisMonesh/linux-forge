# Ensure TCP SYN Cookies Enabled

Security audit found TCP SYN flood protection is currently disabled (`net.ipv4.tcp_syncookies=0`). Set kernel parameter **`net.ipv4.tcp_syncookies=1`** live using `sysctl -w`.
