```bash
grep -n 'LEGACY_DRIFT_DA086' /opt/data/spark/run-core.sh
sed -i 's|LEGACY_DRIFT_DA086|--name core-job|g' /opt/data/spark/run-core.sh
chmod +x /opt/data/spark/run-core.sh
ls -l /opt/data/spark/run-core.sh && head -n 25 /opt/data/spark/run-core.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-core.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
