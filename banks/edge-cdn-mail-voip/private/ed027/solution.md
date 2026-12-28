```bash
grep -n 'LEGACY_DRIFT_ED027' /etc/postfix/maps/data.cf
sed -i 's|LEGACY_DRIFT_ED027|data.corp.internal|g' /etc/postfix/maps/data.cf
cat /etc/postfix/maps/data.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/data.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
