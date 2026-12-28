```bash
grep -n 'LEGACY_DRIFT_ED126' /etc/squid/conf.d/adm.conf
sed -i 's|LEGACY_DRIFT_ED126|allow_adm|g' /etc/squid/conf.d/adm.conf
cat /etc/squid/conf.d/adm.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/adm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED126`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
