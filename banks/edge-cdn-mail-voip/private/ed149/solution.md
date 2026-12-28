```bash
grep -n 'LEGACY_DRIFT_ED149' /etc/squid/conf.d/crm.conf
sed -i 's|LEGACY_DRIFT_ED149|allow_crm|g' /etc/squid/conf.d/crm.conf
cat /etc/squid/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
