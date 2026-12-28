```bash
grep -n 'LEGACY_DRIFT_DA074' /opt/data/spark/run-blob.sh
sed -i 's|LEGACY_DRIFT_DA074|--name blob-job|g' /opt/data/spark/run-blob.sh
chmod +x /opt/data/spark/run-blob.sh
ls -l /opt/data/spark/run-blob.sh && head -n 25 /opt/data/spark/run-blob.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-blob.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
