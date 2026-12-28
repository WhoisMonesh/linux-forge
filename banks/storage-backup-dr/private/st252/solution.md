```bash
grep -n 'LEGACY_DRIFT_ST252' /usr/local/bin/restic-api.sh
sed -i 's|LEGACY_DRIFT_ST252|restic backup /srv/api|g' /usr/local/bin/restic-api.sh
chmod +x /usr/local/bin/restic-api.sh
ls -l /usr/local/bin/restic-api.sh && head -n 25 /usr/local/bin/restic-api.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-api.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
