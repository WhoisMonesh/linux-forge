```bash
grep -n 'LEGACY_DRIFT_ED018' /etc/postfix/maps/cdn.cf
sed -i 's|LEGACY_DRIFT_ED018|cdn.corp.internal|g' /etc/postfix/maps/cdn.cf
cat /etc/postfix/maps/cdn.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cdn.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
