```bash
grep -n 'LEGACY_DRIFT_ED173' /etc/squid/conf.d/hr.conf
sed -i 's|LEGACY_DRIFT_ED173|allow_hr|g' /etc/squid/conf.d/hr.conf
cat /etc/squid/conf.d/hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/hr.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
