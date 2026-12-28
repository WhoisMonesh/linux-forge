```bash
grep -n 'LEGACY_DRIFT_DA095' /opt/data/spark/run-evt.sh
sed -i 's|LEGACY_DRIFT_DA095|--name evt-job|g' /opt/data/spark/run-evt.sh
chmod +x /opt/data/spark/run-evt.sh
ls -l /opt/data/spark/run-evt.sh && head -n 25 /opt/data/spark/run-evt.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-evt.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
