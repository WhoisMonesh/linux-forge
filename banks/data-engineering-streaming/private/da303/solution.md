```bash
grep -n 'LEGACY_DRIFT_DA303' /opt/data/debezium/job.json
sed -i 's|LEGACY_DRIFT_DA303|cdc-job|g' /opt/data/debezium/job.json
cat /opt/data/debezium/job.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/job.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA303`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
