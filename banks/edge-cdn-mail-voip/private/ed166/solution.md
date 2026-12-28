```bash
grep -n 'LEGACY_DRIFT_ED166' /etc/squid/conf.d/geo.conf
sed -i 's|LEGACY_DRIFT_ED166|allow_geo|g' /etc/squid/conf.d/geo.conf
cat /etc/squid/conf.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
