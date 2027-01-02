```bash
grep -n 'legacy_etl_v1_dag' /opt/data/spark/run-alert.sh
sed -i 's|legacy_etl_v1_dag|--name alert-job|g' /opt/data/spark/run-alert.sh
chmod +x /opt/data/spark/run-alert.sh
ls -l /opt/data/spark/run-alert.sh && head -n 25 /opt/data/spark/run-alert.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-alert.sh` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
