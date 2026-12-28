```bash
grep -n 'LEGACY_DRIFT_DA094' /opt/data/spark/run-etl.sh
sed -i 's|LEGACY_DRIFT_DA094|--name etl-job|g' /opt/data/spark/run-etl.sh
chmod +x /opt/data/spark/run-etl.sh
ls -l /opt/data/spark/run-etl.sh && head -n 25 /opt/data/spark/run-etl.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-etl.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
