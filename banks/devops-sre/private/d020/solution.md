```bash
grep -n 'legacy_drain_mode' /usr/local/bin/sysctl-dump.sh
sed -i 's|legacy_drain_mode|sysctl -a|g' /usr/local/bin/sysctl-dump.sh
chmod +x /usr/local/bin/sysctl-dump.sh
ls -l /usr/local/bin/sysctl-dump.sh && head -n 25 /usr/local/bin/sysctl-dump.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/sysctl-dump.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
