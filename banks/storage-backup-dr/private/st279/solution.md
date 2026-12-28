```bash
grep -n 'LEGACY_DRIFT_ST279' /usr/local/bin/restic-edge.sh
sed -i 's|LEGACY_DRIFT_ST279|restic backup /srv/edge|g' /usr/local/bin/restic-edge.sh
chmod +x /usr/local/bin/restic-edge.sh
ls -l /usr/local/bin/restic-edge.sh && head -n 25 /usr/local/bin/restic-edge.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-edge.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
