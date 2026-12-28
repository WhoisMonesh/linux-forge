```bash
sysctl -w net.ipv4.conf.all.send_redirects=0
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Disable Sending ICMP Redirects`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
