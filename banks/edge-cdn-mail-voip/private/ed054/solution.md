```bash
grep -n 'LEGACY_DRIFT_ED054' /etc/postfix/maps/inv.cf
sed -i 's|LEGACY_DRIFT_ED054|inv.corp.internal|g' /etc/postfix/maps/inv.cf
cat /etc/postfix/maps/inv.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/inv.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
