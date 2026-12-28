```bash
grep -n 'LEGACY_DRIFT_ED003' /etc/postfix/maps/alert.cf
sed -i 's|LEGACY_DRIFT_ED003|alert.corp.internal|g' /etc/postfix/maps/alert.cf
cat /etc/postfix/maps/alert.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/alert.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
