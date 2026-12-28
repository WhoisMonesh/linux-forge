```bash
grep -n 'LEGACY_DRIFT_ED052' /etc/postfix/maps/img.cf
sed -i 's|LEGACY_DRIFT_ED052|img.corp.internal|g' /etc/postfix/maps/img.cf
cat /etc/postfix/maps/img.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/img.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
