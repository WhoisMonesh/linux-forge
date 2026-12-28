```bash
grep -n 'LEGACY_DRIFT_ST284' /usr/local/bin/restic-file.sh
sed -i 's|LEGACY_DRIFT_ST284|restic backup /srv/file|g' /usr/local/bin/restic-file.sh
chmod +x /usr/local/bin/restic-file.sh
ls -l /usr/local/bin/restic-file.sh && head -n 25 /usr/local/bin/restic-file.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-file.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
