```bash
grep -n 'LEGACY_DRIFT_ST269' /usr/local/bin/restic-ci.sh
sed -i 's|LEGACY_DRIFT_ST269|restic backup /srv/ci|g' /usr/local/bin/restic-ci.sh
chmod +x /usr/local/bin/restic-ci.sh
ls -l /usr/local/bin/restic-ci.sh && head -n 25 /usr/local/bin/restic-ci.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-ci.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
