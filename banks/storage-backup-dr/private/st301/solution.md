```bash
grep -n 'LEGACY_DRIFT_ST301' /usr/local/bin/restic-ing.sh
sed -i 's|LEGACY_DRIFT_ST301|restic backup /srv/ing|g' /usr/local/bin/restic-ing.sh
chmod +x /usr/local/bin/restic-ing.sh
ls -l /usr/local/bin/restic-ing.sh && head -n 25 /usr/local/bin/restic-ing.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-ing.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
