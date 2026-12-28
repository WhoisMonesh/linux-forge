```bash
grep -n 'LEGACY_DRIFT_DA110' /opt/data/spark/run-hook.sh
sed -i 's|LEGACY_DRIFT_DA110|--name hook-job|g' /opt/data/spark/run-hook.sh
chmod +x /opt/data/spark/run-hook.sh
ls -l /opt/data/spark/run-hook.sh && head -n 25 /opt/data/spark/run-hook.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-hook.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
