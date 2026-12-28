```bash
grep -n 'LEGACY_DRIFT_ED001' /etc/postfix/maps/acct.cf
sed -i 's|LEGACY_DRIFT_ED001|acct.corp.internal|g' /etc/postfix/maps/acct.cf
cat /etc/postfix/maps/acct.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/acct.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
