```bash
grep -n 'LEGACY_DRIFT_ED025' /etc/postfix/maps/crm.cf
sed -i 's|LEGACY_DRIFT_ED025|crm.corp.internal|g' /etc/postfix/maps/crm.cf
cat /etc/postfix/maps/crm.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/crm.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
