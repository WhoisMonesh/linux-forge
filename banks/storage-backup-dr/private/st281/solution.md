```bash
grep -n 'LEGACY_DRIFT_ST281' /usr/local/bin/restic-evt.sh
sed -i 's|LEGACY_DRIFT_ST281|restic backup /srv/evt|g' /usr/local/bin/restic-evt.sh
chmod +x /usr/local/bin/restic-evt.sh
ls -l /usr/local/bin/restic-evt.sh && head -n 25 /usr/local/bin/restic-evt.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-evt.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
