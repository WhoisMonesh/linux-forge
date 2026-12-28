```bash
grep -n 'LEGACY_DRIFT_DA112' /opt/data/spark/run-iam.sh
sed -i 's|LEGACY_DRIFT_DA112|--name iam-job|g' /opt/data/spark/run-iam.sh
chmod +x /opt/data/spark/run-iam.sh
ls -l /opt/data/spark/run-iam.sh && head -n 25 /opt/data/spark/run-iam.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-iam.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
