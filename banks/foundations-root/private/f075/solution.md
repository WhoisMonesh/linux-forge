```bash
tar -czf /var/backups/sysctl-cfg.tar.gz /etc/sysctl.d
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Backup Sysctl Drop-Ins Archive`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
