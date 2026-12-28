```bash
grep -n 'LEGACY_DRIFT_ED159' /etc/squid/conf.d/fed.conf
sed -i 's|LEGACY_DRIFT_ED159|allow_fed|g' /etc/squid/conf.d/fed.conf
cat /etc/squid/conf.d/fed.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/fed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
