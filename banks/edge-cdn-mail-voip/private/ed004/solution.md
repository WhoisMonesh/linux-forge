```bash
grep -n 'LEGACY_DRIFT_ED004' /etc/postfix/maps/api.cf
sed -i 's|LEGACY_DRIFT_ED004|api.corp.internal|g' /etc/postfix/maps/api.cf
cat /etc/postfix/maps/api.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/api.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
