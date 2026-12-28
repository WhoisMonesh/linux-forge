```bash
grep -n 'LEGACY_DRIFT_ED138' /etc/squid/conf.d/bus.conf
sed -i 's|LEGACY_DRIFT_ED138|allow_bus|g' /etc/squid/conf.d/bus.conf
cat /etc/squid/conf.d/bus.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/bus.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
