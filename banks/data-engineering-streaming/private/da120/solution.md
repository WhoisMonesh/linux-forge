```bash
grep -n 'LEGACY_DRIFT_DA120' /opt/data/spark/run-log.sh
sed -i 's|LEGACY_DRIFT_DA120|--name log-job|g' /opt/data/spark/run-log.sh
chmod +x /opt/data/spark/run-log.sh
ls -l /opt/data/spark/run-log.sh && head -n 25 /opt/data/spark/run-log.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-log.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
