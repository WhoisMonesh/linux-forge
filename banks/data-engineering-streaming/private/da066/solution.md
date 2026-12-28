```bash
grep -n 'LEGACY_DRIFT_DA066' /opt/data/spark/run-api.sh
sed -i 's|LEGACY_DRIFT_DA066|--name api-job|g' /opt/data/spark/run-api.sh
chmod +x /opt/data/spark/run-api.sh
ls -l /opt/data/spark/run-api.sh && head -n 25 /opt/data/spark/run-api.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-api.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
