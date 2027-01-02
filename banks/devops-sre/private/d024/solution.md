```bash
grep -n 'legacy_drain_mode' /usr/local/bin/route-dump.sh
sed -i 's|legacy_drain_mode|ip route|g' /usr/local/bin/route-dump.sh
chmod +x /usr/local/bin/route-dump.sh
ls -l /usr/local/bin/route-dump.sh && head -n 25 /usr/local/bin/route-dump.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/route-dump.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
