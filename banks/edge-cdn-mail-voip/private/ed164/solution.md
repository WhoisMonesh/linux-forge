```bash
grep -n 'LEGACY_DRIFT_ED164' /etc/squid/conf.d/form.conf
sed -i 's|LEGACY_DRIFT_ED164|allow_form|g' /etc/squid/conf.d/form.conf
cat /etc/squid/conf.d/form.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/form.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
