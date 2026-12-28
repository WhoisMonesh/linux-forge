```bash
grep -n 'LEGACY_DRIFT_DA104' /opt/data/spark/run-geo.sh
sed -i 's|LEGACY_DRIFT_DA104|--name geo-job|g' /opt/data/spark/run-geo.sh
chmod +x /opt/data/spark/run-geo.sh
ls -l /opt/data/spark/run-geo.sh && head -n 25 /opt/data/spark/run-geo.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-geo.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
