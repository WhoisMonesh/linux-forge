```bash
grep -n 'LEGACY_DRIFT_ED011' /etc/postfix/maps/bill.cf
sed -i 's|LEGACY_DRIFT_ED011|bill.corp.internal|g' /etc/postfix/maps/bill.cf
cat /etc/postfix/maps/bill.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/bill.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
