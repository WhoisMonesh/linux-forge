```bash
grep -n 'LEGACY_DRIFT_DA089' /opt/data/spark/run-data.sh
sed -i 's|LEGACY_DRIFT_DA089|--name data-job|g' /opt/data/spark/run-data.sh
chmod +x /opt/data/spark/run-data.sh
ls -l /opt/data/spark/run-data.sh && head -n 25 /opt/data/spark/run-data.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-data.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
