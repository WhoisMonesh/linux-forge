```bash
grep -n 'LEGACY_DRIFT_DA124' /opt/data/spark/run-meta.sh
sed -i 's|LEGACY_DRIFT_DA124|--name meta-job|g' /opt/data/spark/run-meta.sh
chmod +x /opt/data/spark/run-meta.sh
ls -l /opt/data/spark/run-meta.sh && head -n 25 /opt/data/spark/run-meta.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-meta.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
