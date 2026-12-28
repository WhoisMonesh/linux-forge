```bash
grep -n 'LEGACY_DRIFT_ED042' /etc/postfix/maps/geo.cf
sed -i 's|LEGACY_DRIFT_ED042|geo.corp.internal|g' /etc/postfix/maps/geo.cf
cat /etc/postfix/maps/geo.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/geo.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
