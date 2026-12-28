```bash
grep -n 'LEGACY_DRIFT_DA063' /opt/data/spark/run-acct.sh
sed -i 's|LEGACY_DRIFT_DA063|--name acct-job|g' /opt/data/spark/run-acct.sh
chmod +x /opt/data/spark/run-acct.sh
ls -l /opt/data/spark/run-acct.sh && head -n 25 /opt/data/spark/run-acct.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-acct.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
