```bash
grep -n 'LEGACY_DRIFT_ST290' /usr/local/bin/restic-geo.sh
sed -i 's|LEGACY_DRIFT_ST290|restic backup /srv/geo|g' /usr/local/bin/restic-geo.sh
chmod +x /usr/local/bin/restic-geo.sh
ls -l /usr/local/bin/restic-geo.sh && head -n 25 /usr/local/bin/restic-geo.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-geo.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
