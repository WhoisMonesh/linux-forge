```bash
grep -n 'LEGACY_DRIFT_ED033' /etc/postfix/maps/evt.cf
sed -i 's|LEGACY_DRIFT_ED033|evt.corp.internal|g' /etc/postfix/maps/evt.cf
cat /etc/postfix/maps/evt.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/evt.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
