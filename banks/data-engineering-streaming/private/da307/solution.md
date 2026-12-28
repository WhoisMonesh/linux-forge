```bash
grep -n 'LEGACY_DRIFT_DA307' /opt/data/debezium/mail.json
sed -i 's|LEGACY_DRIFT_DA307|cdc-mail|g' /opt/data/debezium/mail.json
cat /opt/data/debezium/mail.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/mail.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
