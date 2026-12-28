```bash
grep -n 'LEGACY_DRIFT_ED009' /etc/postfix/maps/bak.cf
sed -i 's|LEGACY_DRIFT_ED009|bak.corp.internal|g' /etc/postfix/maps/bak.cf
cat /etc/postfix/maps/bak.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/bak.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
