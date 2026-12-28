```bash
grep -n 'LEGACY_DRIFT_ED030' /etc/postfix/maps/docs.cf
sed -i 's|LEGACY_DRIFT_ED030|docs.corp.internal|g' /etc/postfix/maps/docs.cf
cat /etc/postfix/maps/docs.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/docs.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
