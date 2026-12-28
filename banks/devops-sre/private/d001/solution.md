```bash
grep -n 'LEGACY_DISK_CMD_d001' /usr/local/bin/disk-alert.sh
sed -i 's|LEGACY_DISK_CMD_d001|df -h|g' /usr/local/bin/disk-alert.sh
chmod +x /usr/local/bin/disk-alert.sh
ls -l /usr/local/bin/disk-alert.sh && head -n 25 /usr/local/bin/disk-alert.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/disk-alert.sh` contained a drifted/misconfigured value (`LEGACY_DISK_CMD_d001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
