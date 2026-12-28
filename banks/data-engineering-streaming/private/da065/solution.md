```bash
grep -n 'LEGACY_DRIFT_DA065' /opt/data/spark/run-alert.sh
sed -i 's|LEGACY_DRIFT_DA065|--name alert-job|g' /opt/data/spark/run-alert.sh
chmod +x /opt/data/spark/run-alert.sh
ls -l /opt/data/spark/run-alert.sh && head -n 25 /opt/data/spark/run-alert.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-alert.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
