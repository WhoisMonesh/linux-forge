```bash
grep -n 'LEGACY_DRIFT_ED051' /etc/postfix/maps/idx.cf
sed -i 's|LEGACY_DRIFT_ED051|idx.corp.internal|g' /etc/postfix/maps/idx.cf
cat /etc/postfix/maps/idx.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/idx.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
