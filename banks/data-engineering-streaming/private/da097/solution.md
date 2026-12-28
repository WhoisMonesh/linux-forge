```bash
grep -n 'LEGACY_DRIFT_DA097' /opt/data/spark/run-fed.sh
sed -i 's|LEGACY_DRIFT_DA097|--name fed-job|g' /opt/data/spark/run-fed.sh
chmod +x /opt/data/spark/run-fed.sh
ls -l /opt/data/spark/run-fed.sh && head -n 25 /opt/data/spark/run-fed.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-fed.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
