```bash
grep -n 'LEGACY_DRIFT_DA073' /opt/data/spark/run-bill.sh
sed -i 's|LEGACY_DRIFT_DA073|--name bill-job|g' /opt/data/spark/run-bill.sh
chmod +x /opt/data/spark/run-bill.sh
ls -l /opt/data/spark/run-bill.sh && head -n 25 /opt/data/spark/run-bill.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-bill.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
