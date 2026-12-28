```bash
grep -n 'LEGACY_DRIFT_ED024' /etc/postfix/maps/core.cf
sed -i 's|LEGACY_DRIFT_ED024|core.corp.internal|g' /etc/postfix/maps/core.cf
cat /etc/postfix/maps/core.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/core.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
