```bash
grep -n 'LEGACY_DRIFT_DA093' /opt/data/spark/run-edge.sh
sed -i 's|LEGACY_DRIFT_DA093|--name edge-job|g' /opt/data/spark/run-edge.sh
chmod +x /opt/data/spark/run-edge.sh
ls -l /opt/data/spark/run-edge.sh && head -n 25 /opt/data/spark/run-edge.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-edge.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
