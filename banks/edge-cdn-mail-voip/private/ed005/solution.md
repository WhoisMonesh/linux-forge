```bash
grep -n 'LEGACY_DRIFT_ED005' /etc/postfix/maps/app.cf
sed -i 's|LEGACY_DRIFT_ED005|app.corp.internal|g' /etc/postfix/maps/app.cf
cat /etc/postfix/maps/app.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/app.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
