```bash
grep -n 'LEGACY_DRIFT_ST283' /usr/local/bin/restic-fed.sh
sed -i 's|LEGACY_DRIFT_ST283|restic backup /srv/fed|g' /usr/local/bin/restic-fed.sh
chmod +x /usr/local/bin/restic-fed.sh
ls -l /usr/local/bin/restic-fed.sh && head -n 25 /usr/local/bin/restic-fed.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-fed.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
