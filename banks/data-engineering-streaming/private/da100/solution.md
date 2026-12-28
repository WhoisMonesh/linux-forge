```bash
grep -n 'LEGACY_DRIFT_DA100' /opt/data/spark/run-flag.sh
sed -i 's|LEGACY_DRIFT_DA100|--name flag-job|g' /opt/data/spark/run-flag.sh
chmod +x /opt/data/spark/run-flag.sh
ls -l /opt/data/spark/run-flag.sh && head -n 25 /opt/data/spark/run-flag.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-flag.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
