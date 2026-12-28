```bash
grep -n 'LEGACY_DRIFT_ED019' /etc/postfix/maps/cert.cf
sed -i 's|LEGACY_DRIFT_ED019|cert.corp.internal|g' /etc/postfix/maps/cert.cf
cat /etc/postfix/maps/cert.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cert.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
