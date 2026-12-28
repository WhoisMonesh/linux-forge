```bash
grep -n 'LEGACY_DRIFT_ED032' /etc/postfix/maps/etl.cf
sed -i 's|LEGACY_DRIFT_ED032|etl.corp.internal|g' /etc/postfix/maps/etl.cf
cat /etc/postfix/maps/etl.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/etl.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
