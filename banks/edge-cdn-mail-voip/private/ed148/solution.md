```bash
grep -n 'LEGACY_DRIFT_ED148' /etc/squid/conf.d/core.conf
sed -i 's|LEGACY_DRIFT_ED148|allow_core|g' /etc/squid/conf.d/core.conf
cat /etc/squid/conf.d/core.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/core.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
