```bash
grep -n 'LEGACY_DRIFT_ST299' /usr/local/bin/restic-idx.sh
sed -i 's|LEGACY_DRIFT_ST299|restic backup /srv/idx|g' /usr/local/bin/restic-idx.sh
chmod +x /usr/local/bin/restic-idx.sh
ls -l /usr/local/bin/restic-idx.sh && head -n 25 /usr/local/bin/restic-idx.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-idx.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
