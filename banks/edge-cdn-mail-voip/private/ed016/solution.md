```bash
grep -n 'LEGACY_DRIFT_ED016' /etc/postfix/maps/calc.cf
sed -i 's|LEGACY_DRIFT_ED016|calc.corp.internal|g' /etc/postfix/maps/calc.cf
cat /etc/postfix/maps/calc.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/calc.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
