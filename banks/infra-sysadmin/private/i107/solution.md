```bash
sysctl -w net.ipv4.conf.all.accept_redirects=0
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Disable ICMP Redirect Acceptance`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
