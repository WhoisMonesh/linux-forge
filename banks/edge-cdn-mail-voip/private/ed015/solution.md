```bash
grep -n 'LEGACY_DRIFT_ED015' /etc/postfix/maps/cache.cf
sed -i 's|LEGACY_DRIFT_ED015|cache.corp.internal|g' /etc/postfix/maps/cache.cf
cat /etc/postfix/maps/cache.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cache.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
