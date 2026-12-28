```bash
grep -n 'LEGACY_DRIFT_DA076' /opt/data/spark/run-bus.sh
sed -i 's|LEGACY_DRIFT_DA076|--name bus-job|g' /opt/data/spark/run-bus.sh
chmod +x /opt/data/spark/run-bus.sh
ls -l /opt/data/spark/run-bus.sh && head -n 25 /opt/data/spark/run-bus.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-bus.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
