```bash
grep -n 'LEGACY_DRIFT_ED049' /etc/postfix/maps/hr.cf
sed -i 's|LEGACY_DRIFT_ED049|hr.corp.internal|g' /etc/postfix/maps/hr.cf
cat /etc/postfix/maps/hr.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/hr.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
