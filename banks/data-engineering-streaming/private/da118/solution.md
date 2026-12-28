```bash
grep -n 'LEGACY_DRIFT_DA118' /opt/data/spark/run-key.sh
sed -i 's|LEGACY_DRIFT_DA118|--name key-job|g' /opt/data/spark/run-key.sh
chmod +x /opt/data/spark/run-key.sh
ls -l /opt/data/spark/run-key.sh && head -n 25 /opt/data/spark/run-key.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-key.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
