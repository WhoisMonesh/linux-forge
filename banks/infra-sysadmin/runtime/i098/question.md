# Enforce Reverse Path Filtering

Security audit found IP spoofing protection is currently disabled (`net.ipv4.conf.all.rp_filter=0`). Set kernel parameter **`net.ipv4.conf.all.rp_filter=1`** live using `sysctl -w`.
