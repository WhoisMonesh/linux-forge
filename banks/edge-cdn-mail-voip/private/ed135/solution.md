```bash
grep -n 'LEGACY_DRIFT_ED135' /etc/squid/conf.d/bill.conf
sed -i 's|LEGACY_DRIFT_ED135|allow_bill|g' /etc/squid/conf.d/bill.conf
cat /etc/squid/conf.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/bill.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
