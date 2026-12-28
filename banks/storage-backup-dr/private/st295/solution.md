```bash
grep -n 'LEGACY_DRIFT_ST295' /usr/local/bin/restic-ha.sh
sed -i 's|LEGACY_DRIFT_ST295|restic backup /srv/ha|g' /usr/local/bin/restic-ha.sh
chmod +x /usr/local/bin/restic-ha.sh
ls -l /usr/local/bin/restic-ha.sh && head -n 25 /usr/local/bin/restic-ha.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-ha.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
