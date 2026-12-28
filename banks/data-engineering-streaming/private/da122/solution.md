```bash
grep -n 'LEGACY_DRIFT_DA122' /opt/data/spark/run-map.sh
sed -i 's|LEGACY_DRIFT_DA122|--name map-job|g' /opt/data/spark/run-map.sh
chmod +x /opt/data/spark/run-map.sh
ls -l /opt/data/spark/run-map.sh && head -n 25 /opt/data/spark/run-map.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-map.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
