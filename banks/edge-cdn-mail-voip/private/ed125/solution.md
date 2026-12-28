```bash
grep -n 'LEGACY_DRIFT_ED125' /etc/squid/conf.d/acct.conf
sed -i 's|LEGACY_DRIFT_ED125|allow_acct|g' /etc/squid/conf.d/acct.conf
cat /etc/squid/conf.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/acct.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
