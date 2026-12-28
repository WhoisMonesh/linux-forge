```bash
grep -n 'LEGACY_DRIFT_ST285' /usr/local/bin/restic-fin.sh
sed -i 's|LEGACY_DRIFT_ST285|restic backup /srv/fin|g' /usr/local/bin/restic-fin.sh
chmod +x /usr/local/bin/restic-fin.sh
ls -l /usr/local/bin/restic-fin.sh && head -n 25 /usr/local/bin/restic-fin.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-fin.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
