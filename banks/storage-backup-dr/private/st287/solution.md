```bash
grep -n 'LEGACY_DRIFT_ST287' /usr/local/bin/restic-flow.sh
sed -i 's|LEGACY_DRIFT_ST287|restic backup /srv/flow|g' /usr/local/bin/restic-flow.sh
chmod +x /usr/local/bin/restic-flow.sh
ls -l /usr/local/bin/restic-flow.sh && head -n 25 /usr/local/bin/restic-flow.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-flow.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
