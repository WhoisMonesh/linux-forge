```bash
grep -n 'legacy_etl_v1_dag' /opt/data/spark/run-cache.sh
sed -i 's|legacy_etl_v1_dag|--name cache-job|g' /opt/data/spark/run-cache.sh
chmod +x /opt/data/spark/run-cache.sh
ls -l /opt/data/spark/run-cache.sh && head -n 25 /opt/data/spark/run-cache.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-cache.sh` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
