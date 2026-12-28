```bash
grep -n 'LEGACY_DRIFT_ED170' /etc/squid/conf.d/gw.conf
sed -i 's|LEGACY_DRIFT_ED170|allow_gw|g' /etc/squid/conf.d/gw.conf
cat /etc/squid/conf.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/gw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
