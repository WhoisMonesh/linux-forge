```bash
grep -n 'LEGACY_DRIFT_DA080' /opt/data/spark/run-cdn.sh
sed -i 's|LEGACY_DRIFT_DA080|--name cdn-job|g' /opt/data/spark/run-cdn.sh
chmod +x /opt/data/spark/run-cdn.sh
ls -l /opt/data/spark/run-cdn.sh && head -n 25 /opt/data/spark/run-cdn.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-cdn.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
