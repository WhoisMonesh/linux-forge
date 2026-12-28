```bash
grep -n 'LEGACY_DRIFT_ED047' /etc/postfix/maps/ha.cf
sed -i 's|LEGACY_DRIFT_ED047|ha.corp.internal|g' /etc/postfix/maps/ha.cf
cat /etc/postfix/maps/ha.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/ha.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
