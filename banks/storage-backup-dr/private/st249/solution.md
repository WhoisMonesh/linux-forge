```bash
grep -n 'LEGACY_DRIFT_ST249' /usr/local/bin/restic-acct.sh
sed -i 's|LEGACY_DRIFT_ST249|restic backup /srv/acct|g' /usr/local/bin/restic-acct.sh
chmod +x /usr/local/bin/restic-acct.sh
ls -l /usr/local/bin/restic-acct.sh && head -n 25 /usr/local/bin/restic-acct.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-acct.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
