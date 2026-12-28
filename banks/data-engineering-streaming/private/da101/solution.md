```bash
grep -n 'LEGACY_DRIFT_DA101' /opt/data/spark/run-flow.sh
sed -i 's|LEGACY_DRIFT_DA101|--name flow-job|g' /opt/data/spark/run-flow.sh
chmod +x /opt/data/spark/run-flow.sh
ls -l /opt/data/spark/run-flow.sh && head -n 25 /opt/data/spark/run-flow.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-flow.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
