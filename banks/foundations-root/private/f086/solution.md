```bash
sha256sum /etc/sysctl.conf > /root/sysctl.sha256
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `SHA-256 Digest of sysctl.conf`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
