```bash
grep -n 'LEGACY_DRIFT_ED028' /etc/postfix/maps/db.cf
sed -i 's|LEGACY_DRIFT_ED028|db.corp.internal|g' /etc/postfix/maps/db.cf
cat /etc/postfix/maps/db.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/db.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
