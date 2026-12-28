```bash
grep -n 'LEGACY_DRIFT_DA119' /opt/data/spark/run-kiosk.sh
sed -i 's|LEGACY_DRIFT_DA119|--name kiosk-job|g' /opt/data/spark/run-kiosk.sh
chmod +x /opt/data/spark/run-kiosk.sh
ls -l /opt/data/spark/run-kiosk.sh && head -n 25 /opt/data/spark/run-kiosk.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-kiosk.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
