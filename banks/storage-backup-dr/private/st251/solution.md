```bash
grep -n 'LEGACY_DRIFT_ST251' /usr/local/bin/restic-alert.sh
sed -i 's|LEGACY_DRIFT_ST251|restic backup /srv/alert|g' /usr/local/bin/restic-alert.sh
chmod +x /usr/local/bin/restic-alert.sh
ls -l /usr/local/bin/restic-alert.sh && head -n 25 /usr/local/bin/restic-alert.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-alert.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
