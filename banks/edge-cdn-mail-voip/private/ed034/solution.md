```bash
grep -n 'LEGACY_DRIFT_ED034' /etc/postfix/maps/exp.cf
sed -i 's|LEGACY_DRIFT_ED034|exp.corp.internal|g' /etc/postfix/maps/exp.cf
cat /etc/postfix/maps/exp.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/exp.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
