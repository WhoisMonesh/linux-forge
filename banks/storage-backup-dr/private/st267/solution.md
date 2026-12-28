```bash
grep -n 'LEGACY_DRIFT_ST267' /usr/local/bin/restic-cert.sh
sed -i 's|LEGACY_DRIFT_ST267|restic backup /srv/cert|g' /usr/local/bin/restic-cert.sh
chmod +x /usr/local/bin/restic-cert.sh
ls -l /usr/local/bin/restic-cert.sh && head -n 25 /usr/local/bin/restic-cert.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-cert.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
