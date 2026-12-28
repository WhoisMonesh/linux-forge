```bash
grep -n 'LEGACY_DRIFT_DA115' /opt/data/spark/run-ing.sh
sed -i 's|LEGACY_DRIFT_DA115|--name ing-job|g' /opt/data/spark/run-ing.sh
chmod +x /opt/data/spark/run-ing.sh
ls -l /opt/data/spark/run-ing.sh && head -n 25 /opt/data/spark/run-ing.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-ing.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
