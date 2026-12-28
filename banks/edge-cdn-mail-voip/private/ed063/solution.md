```bash
grep -n 'LEGACY_DRIFT_ED063' /etc/dovecot/conf.d/90-acct.conf
sed -i 's|LEGACY_DRIFT_ED063|namespace acct|g' /etc/dovecot/conf.d/90-acct.conf
cat /etc/dovecot/conf.d/90-acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-acct.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
