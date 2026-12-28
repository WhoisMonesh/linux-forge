```bash
grep -n 'LEGACY_DRIFT_ED058' /etc/postfix/maps/log.cf
sed -i 's|LEGACY_DRIFT_ED058|log.corp.internal|g' /etc/postfix/maps/log.cf
cat /etc/postfix/maps/log.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/log.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
