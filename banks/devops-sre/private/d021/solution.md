```bash
grep -n 'legacy_drain_mode' /usr/local/bin/lvm-check.sh
sed -i 's|legacy_drain_mode|lvs|g' /usr/local/bin/lvm-check.sh
chmod +x /usr/local/bin/lvm-check.sh
ls -l /usr/local/bin/lvm-check.sh && head -n 25 /usr/local/bin/lvm-check.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/lvm-check.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
