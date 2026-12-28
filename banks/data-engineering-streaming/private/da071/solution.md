```bash
grep -n 'LEGACY_DRIFT_DA071' /opt/data/spark/run-bak.sh
sed -i 's|LEGACY_DRIFT_DA071|--name bak-job|g' /opt/data/spark/run-bak.sh
chmod +x /opt/data/spark/run-bak.sh
ls -l /opt/data/spark/run-bak.sh && head -n 25 /opt/data/spark/run-bak.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-bak.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
