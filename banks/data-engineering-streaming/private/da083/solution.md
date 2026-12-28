```bash
grep -n 'LEGACY_DRIFT_DA083' /opt/data/spark/run-ci.sh
sed -i 's|LEGACY_DRIFT_DA083|--name ci-job|g' /opt/data/spark/run-ci.sh
chmod +x /opt/data/spark/run-ci.sh
ls -l /opt/data/spark/run-ci.sh && head -n 25 /opt/data/spark/run-ci.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-ci.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
