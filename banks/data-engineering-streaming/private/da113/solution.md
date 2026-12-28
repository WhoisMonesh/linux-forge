```bash
grep -n 'LEGACY_DRIFT_DA113' /opt/data/spark/run-idx.sh
sed -i 's|LEGACY_DRIFT_DA113|--name idx-job|g' /opt/data/spark/run-idx.sh
chmod +x /opt/data/spark/run-idx.sh
ls -l /opt/data/spark/run-idx.sh && head -n 25 /opt/data/spark/run-idx.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-idx.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
