```bash
grep -n 'LEGACY_DRIFT_DA077' /opt/data/spark/run-cache.sh
sed -i 's|LEGACY_DRIFT_DA077|--name cache-job|g' /opt/data/spark/run-cache.sh
chmod +x /opt/data/spark/run-cache.sh
ls -l /opt/data/spark/run-cache.sh && head -n 25 /opt/data/spark/run-cache.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-cache.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
