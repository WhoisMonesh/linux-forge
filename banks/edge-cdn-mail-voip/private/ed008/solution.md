```bash
grep -n 'LEGACY_DRIFT_ED008' /etc/postfix/maps/auto.cf
sed -i 's|LEGACY_DRIFT_ED008|auto.corp.internal|g' /etc/postfix/maps/auto.cf
cat /etc/postfix/maps/auto.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/auto.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
