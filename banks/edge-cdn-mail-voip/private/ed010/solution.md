```bash
grep -n 'LEGACY_DRIFT_ED010' /etc/postfix/maps/batch.cf
sed -i 's|LEGACY_DRIFT_ED010|batch.corp.internal|g' /etc/postfix/maps/batch.cf
cat /etc/postfix/maps/batch.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/batch.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
