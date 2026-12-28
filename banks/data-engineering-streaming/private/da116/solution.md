```bash
grep -n 'LEGACY_DRIFT_DA116' /opt/data/spark/run-inv.sh
sed -i 's|LEGACY_DRIFT_DA116|--name inv-job|g' /opt/data/spark/run-inv.sh
chmod +x /opt/data/spark/run-inv.sh
ls -l /opt/data/spark/run-inv.sh && head -n 25 /opt/data/spark/run-inv.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-inv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
