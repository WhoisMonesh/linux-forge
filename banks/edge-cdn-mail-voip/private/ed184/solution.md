```bash
grep -n 'LEGACY_DRIFT_ED184' /etc/squid/conf.d/map.conf
sed -i 's|LEGACY_DRIFT_ED184|allow_map|g' /etc/squid/conf.d/map.conf
cat /etc/squid/conf.d/map.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/map.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
