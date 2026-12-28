```bash
grep -n 'LEGACY_DRIFT_ST305' /usr/local/bin/restic-kiosk.sh
sed -i 's|LEGACY_DRIFT_ST305|restic backup /srv/kiosk|g' /usr/local/bin/restic-kiosk.sh
chmod +x /usr/local/bin/restic-kiosk.sh
ls -l /usr/local/bin/restic-kiosk.sh && head -n 25 /usr/local/bin/restic-kiosk.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-kiosk.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST305`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
