```bash
grep -n 'LEGACY_DRIFT_DA291' /opt/data/debezium/git.json
sed -i 's|LEGACY_DRIFT_DA291|cdc-git|g' /opt/data/debezium/git.json
cat /opt/data/debezium/git.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/git.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
