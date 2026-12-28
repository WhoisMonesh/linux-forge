```bash
grep -n 'LEGACY_DRIFT_DA090' /opt/data/spark/run-db.sh
sed -i 's|LEGACY_DRIFT_DA090|--name db-job|g' /opt/data/spark/run-db.sh
chmod +x /opt/data/spark/run-db.sh
ls -l /opt/data/spark/run-db.sh && head -n 25 /opt/data/spark/run-db.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-db.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
