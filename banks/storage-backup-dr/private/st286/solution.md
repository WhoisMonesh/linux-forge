```bash
grep -n 'LEGACY_DRIFT_ST286' /usr/local/bin/restic-flag.sh
sed -i 's|LEGACY_DRIFT_ST286|restic backup /srv/flag|g' /usr/local/bin/restic-flag.sh
chmod +x /usr/local/bin/restic-flag.sh
ls -l /usr/local/bin/restic-flag.sh && head -n 25 /usr/local/bin/restic-flag.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-flag.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
