```bash
grep -n 'LEGACY_DRIFT_ST304' /usr/local/bin/restic-key.sh
sed -i 's|LEGACY_DRIFT_ST304|restic backup /srv/key|g' /usr/local/bin/restic-key.sh
chmod +x /usr/local/bin/restic-key.sh
ls -l /usr/local/bin/restic-key.sh && head -n 25 /usr/local/bin/restic-key.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-key.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST304`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
