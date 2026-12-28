```bash
grep -n 'LEGACY_DRIFT_ST306' /usr/local/bin/restic-log.sh
sed -i 's|LEGACY_DRIFT_ST306|restic backup /srv/log|g' /usr/local/bin/restic-log.sh
chmod +x /usr/local/bin/restic-log.sh
ls -l /usr/local/bin/restic-log.sh && head -n 25 /usr/local/bin/restic-log.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-log.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
