```bash
grep -n 'LEGACY_DRIFT_ED035' /etc/postfix/maps/fed.cf
sed -i 's|LEGACY_DRIFT_ED035|fed.corp.internal|g' /etc/postfix/maps/fed.cf
cat /etc/postfix/maps/fed.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/fed.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
