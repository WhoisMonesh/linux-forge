```bash
grep -n 'LEGACY_DRIFT_ED056' /etc/postfix/maps/key.cf
sed -i 's|LEGACY_DRIFT_ED056|key.corp.internal|g' /etc/postfix/maps/key.cf
cat /etc/postfix/maps/key.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/key.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
