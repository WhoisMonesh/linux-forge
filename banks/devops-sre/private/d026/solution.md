```bash
grep -n 'legacy_drain_mode' /usr/local/bin/journal-err.sh
sed -i 's|legacy_drain_mode|journalctl|g' /usr/local/bin/journal-err.sh
chmod +x /usr/local/bin/journal-err.sh
ls -l /usr/local/bin/journal-err.sh && head -n 25 /usr/local/bin/journal-err.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/journal-err.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
