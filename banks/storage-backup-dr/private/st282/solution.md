```bash
grep -n 'LEGACY_DRIFT_ST282' /usr/local/bin/restic-exp.sh
sed -i 's|LEGACY_DRIFT_ST282|restic backup /srv/exp|g' /usr/local/bin/restic-exp.sh
chmod +x /usr/local/bin/restic-exp.sh
ls -l /usr/local/bin/restic-exp.sh && head -n 25 /usr/local/bin/restic-exp.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-exp.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
