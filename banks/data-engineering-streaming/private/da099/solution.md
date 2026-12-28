```bash
grep -n 'LEGACY_DRIFT_DA099' /opt/data/spark/run-fin.sh
sed -i 's|LEGACY_DRIFT_DA099|--name fin-job|g' /opt/data/spark/run-fin.sh
chmod +x /opt/data/spark/run-fin.sh
ls -l /opt/data/spark/run-fin.sh && head -n 25 /opt/data/spark/run-fin.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-fin.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
