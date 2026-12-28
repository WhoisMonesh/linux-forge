```bash
grep -n 'LEGACY_DRIFT_ED036' /etc/postfix/maps/file.cf
sed -i 's|LEGACY_DRIFT_ED036|file.corp.internal|g' /etc/postfix/maps/file.cf
cat /etc/postfix/maps/file.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/file.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
