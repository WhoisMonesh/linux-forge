```bash
grep -n 'LEGACY_DRIFT_DA108' /opt/data/spark/run-gw.sh
sed -i 's|LEGACY_DRIFT_DA108|--name gw-job|g' /opt/data/spark/run-gw.sh
chmod +x /opt/data/spark/run-gw.sh
ls -l /opt/data/spark/run-gw.sh && head -n 25 /opt/data/spark/run-gw.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-gw.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
