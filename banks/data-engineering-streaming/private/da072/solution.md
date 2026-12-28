```bash
grep -n 'LEGACY_DRIFT_DA072' /opt/data/spark/run-batch.sh
sed -i 's|LEGACY_DRIFT_DA072|--name batch-job|g' /opt/data/spark/run-batch.sh
chmod +x /opt/data/spark/run-batch.sh
ls -l /opt/data/spark/run-batch.sh && head -n 25 /opt/data/spark/run-batch.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-batch.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
