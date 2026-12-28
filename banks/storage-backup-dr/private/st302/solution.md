```bash
grep -n 'LEGACY_DRIFT_ST302' /usr/local/bin/restic-inv.sh
sed -i 's|LEGACY_DRIFT_ST302|restic backup /srv/inv|g' /usr/local/bin/restic-inv.sh
chmod +x /usr/local/bin/restic-inv.sh
ls -l /usr/local/bin/restic-inv.sh && head -n 25 /usr/local/bin/restic-inv.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-inv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
