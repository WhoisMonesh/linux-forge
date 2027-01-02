```bash
grep -n 'legacy_drain_mode' /usr/local/bin/ip-dump.sh
sed -i 's|legacy_drain_mode|ip addr|g' /usr/local/bin/ip-dump.sh
chmod +x /usr/local/bin/ip-dump.sh
ls -l /usr/local/bin/ip-dump.sh && head -n 25 /usr/local/bin/ip-dump.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/ip-dump.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
