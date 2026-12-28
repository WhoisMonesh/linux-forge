```bash
grep -n 'LEGACY_DRIFT_ED140' /etc/squid/conf.d/calc.conf
sed -i 's|LEGACY_DRIFT_ED140|allow_calc|g' /etc/squid/conf.d/calc.conf
cat /etc/squid/conf.d/calc.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/calc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
