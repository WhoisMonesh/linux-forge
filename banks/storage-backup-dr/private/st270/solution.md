```bash
grep -n 'LEGACY_DRIFT_ST270' /usr/local/bin/restic-cli.sh
sed -i 's|LEGACY_DRIFT_ST270|restic backup /srv/cli|g' /usr/local/bin/restic-cli.sh
chmod +x /usr/local/bin/restic-cli.sh
ls -l /usr/local/bin/restic-cli.sh && head -n 25 /usr/local/bin/restic-cli.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-cli.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
