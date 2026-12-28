```bash
grep -n 'LEGACY_DRIFT_DA084' /opt/data/spark/run-cli.sh
sed -i 's|LEGACY_DRIFT_DA084|--name cli-job|g' /opt/data/spark/run-cli.sh
chmod +x /opt/data/spark/run-cli.sh
ls -l /opt/data/spark/run-cli.sh && head -n 25 /opt/data/spark/run-cli.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-cli.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
