```bash
grep -n 'LEGACY_DRIFT_ED171' /etc/squid/conf.d/ha.conf
sed -i 's|LEGACY_DRIFT_ED171|allow_ha|g' /etc/squid/conf.d/ha.conf
cat /etc/squid/conf.d/ha.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/ha.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
