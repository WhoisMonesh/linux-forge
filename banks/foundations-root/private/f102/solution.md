```bash
sysctl -a | grep 'net.ipv4' > /root/t_ipv4_sysctl.txt
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Extract Sysctl IPv4 Parameters`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
