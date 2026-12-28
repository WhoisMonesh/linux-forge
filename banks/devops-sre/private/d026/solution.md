```bash
grep -n 'LEGACY_DRIFT_D026' /usr/local/bin/journal-err.sh
sed -i 's|LEGACY_DRIFT_D026|journalctl|g' /usr/local/bin/journal-err.sh
chmod +x /usr/local/bin/journal-err.sh
ls -l /usr/local/bin/journal-err.sh && head -n 25 /usr/local/bin/journal-err.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/journal-err.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
